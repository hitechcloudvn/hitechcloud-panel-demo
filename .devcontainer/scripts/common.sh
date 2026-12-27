# Shared by setup.sh, start.sh, info.sh and smoke.sh. Sourced, not run.
# shellcheck shell=bash

RELEASES_REPO="${HC_RELEASES_REPO:-hitechcloudvn/hitechcloud-panel-releases}"
HOST_NAME="hc-panel-host"
HOST_IMAGE="hc-panel-host:local"
STATE="${HC_DEMO_STATE:-/var/tmp/hc-demo}"
MIRROR_PORT=8099
USER_PORT=2083
ADMIN_PORT=2087
DEMO_USER=demo
ADMIN_USER=admin
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# The release signing key: the same Ed25519 key, and key id, the panel's own
# installer checks SHA256SUMS.sig against.
RELEASE_KEY_ID=e36116ab8dcff9ab
RELEASE_KEY_PEM='-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAWBbwbpd57b0Cw9Wem6QkzqI/PlV1GI7Uey7Xms/Dr+c=
-----END PUBLIC KEY-----'

say() { printf '\033[1;34m[demo]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[demo]\033[0m %s\n' "$*" >&2; }

state_init() {
    sudo mkdir -p "$STATE" && sudo chown "$(id -u):$(id -g)" "$STATE"
}

set_status() { printf '%s\n' "$1" > "$STATE/status"; }
get_status() { cat "$STATE/status" 2>/dev/null || echo "not-started"; }

# Docker inside the Codespace (the docker-in-docker feature); through sudo
# when the socket is not open to this user yet.
SUDO_DOCKER=""
docker() { if [ -n "$SUDO_DOCKER" ]; then sudo docker "$@"; else command docker "$@"; fi; }

# Some hosts (GitHub's runners among them) have no legacy iptables nat table,
# so dockerd started by the docker-in-docker feature exits at once. Switch to
# the nftables backend and start it again.
docker_nft_restart() {
    pgrep -x dockerd >/dev/null && return 0
    warn "dockerd is not running; starting it again with iptables-nft"
    sudo update-alternatives --set iptables /usr/sbin/iptables-nft >/dev/null 2>&1 || true
    sudo update-alternatives --set ip6tables /usr/sbin/ip6tables-nft >/dev/null 2>&1 || true
    if [ -x /usr/local/share/docker-init.sh ]; then
        sudo /usr/local/share/docker-init.sh true >/dev/null 2>&1 || true
    fi
    pgrep -x dockerd >/dev/null || (sudo nohup dockerd >/tmp/dockerd-nft.log 2>&1 &)
}

wait_docker() {
    for i in $(seq 1 90); do
        [ "$i" = 10 ] && docker_nft_restart
        command docker info >/dev/null 2>&1 && return 0
        if sudo -n docker info >/dev/null 2>&1; then SUDO_DOCKER=1; return 0; fi
        sleep 2
    done
    warn "Docker in the Codespace did not start."
    command docker info 2>&1 | tail -5 >&2 || true
    ls -l /var/run/docker.sock >&2 2>&1 || true
    id >&2
    pgrep -a dockerd >&2 || warn "dockerd is not running"
    sudo grep -hiE 'level=(error|fatal)|failed to start' /tmp/dockerd.log /tmp/dockerd-nft.log >&2 2>/dev/null || true
    return 1
}

gh_api() {
    local auth=()
    [ -n "${GITHUB_TOKEN:-}" ] && auth=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
    curl -fsSL --retry 3 --connect-timeout 20 -H "Accept: application/vnd.github+json" "${auth[@]}" "https://api.github.com/$1"
}

# Prints the newest published panel release tag (panel-v<version>), or nothing.
latest_panel_tag() {
    gh_api "repos/${RELEASES_REPO}/releases?per_page=50" 2>/dev/null |
        jq -r '[.[] | select(.draft == false and (.tag_name | startswith("panel-v")))] | sort_by(.published_at) | reverse | .[0].tag_name // empty'
}

# Downloads every asset of the release into a local mirror laid out the way
# the installer reads one (<mirror>/releases/<version>/<file>) and checks the
# signature and the checksums before anything is used.
fetch_release() {
    local tag="$1" version="${1#panel-v}" dir
    dir="$STATE/mirror/releases/$version"
    mkdir -p "$dir"
    gh_api "repos/${RELEASES_REPO}/releases/tags/${tag}" > "$STATE/release.json"
    jq -r '.assets[] | [.name, .browser_download_url] | @tsv' "$STATE/release.json" |
        while IFS=$'\t' read -r name url; do
            [ -s "$dir/$name" ] && continue
            say "downloading $name"
            curl -fsSL --retry 3 --connect-timeout 20 "$url" -o "$dir/$name.part" && mv "$dir/$name.part" "$dir/$name"
        done
    ln -sfn "$version" "$STATE/mirror/releases/latest"
    local asset="hitechcloudcli-linux-amd64"
    for f in "$asset" SHA256SUMS SHA256SUMS.sig; do
        [ -s "$dir/$f" ] || { warn "release $tag has no $f"; return 2; }
    done
    printf '%s\n' "$RELEASE_KEY_PEM" > "$STATE/release.pem"
    local kind id b64 extra
    read -r kind id b64 extra < "$dir/SHA256SUMS.sig" || true
    if [ "${kind:-}" != htc-ed25519-sig ] || [ "${id:-}" != "$RELEASE_KEY_ID" ] || [ -z "${b64:-}" ] || [ -n "${extra:-}" ] ||
       ! printf '%s' "$b64" | openssl base64 -d -A > "$STATE/sig.bin" 2>/dev/null ||
       ! openssl pkeyutl -verify -pubin -inkey "$STATE/release.pem" -rawin -in "$dir/SHA256SUMS" -sigfile "$STATE/sig.bin" >/dev/null 2>&1; then
        warn "SHA256SUMS.sig of $tag does not verify against the release key $RELEASE_KEY_ID"
        return 3
    fi
    (cd "$dir" && sha256sum -c --ignore-missing --quiet SHA256SUMS) || { warn "a file of $tag does not match SHA256SUMS"; return 3; }
    printf '%s\n' "$version" > "$STATE/version"
    say "release $tag verified"
}

host_up() {
    docker image inspect "$HOST_IMAGE" >/dev/null 2>&1 || docker build -q -t "$HOST_IMAGE" "$HERE/panel-host" >/dev/null
    if ! docker container inspect "$HOST_NAME" >/dev/null 2>&1; then
        mkdir -p "$STATE/mirror"
        docker run -d --name "$HOST_NAME" --hostname panel.demo.internal \
            --privileged --cgroupns=host -v /sys/fs/cgroup:/sys/fs/cgroup:rw \
            --tmpfs /run --tmpfs /run/lock \
            -p "$USER_PORT:$USER_PORT" -p "$ADMIN_PORT:$ADMIN_PORT" \
            -v "$STATE/mirror:/srv/mirror:ro" \
            "$HOST_IMAGE" >/dev/null
    else
        docker start "$HOST_NAME" >/dev/null
    fi
    local s=""
    for _ in $(seq 1 60); do
        s=$(docker exec "$HOST_NAME" systemctl is-system-running 2>/dev/null || true)
        case "$s" in running|degraded) return 0 ;; esac
        sleep 2
    done
    warn "systemd in $HOST_NAME did not come up (state: ${s:-unknown})"
    return 1
}

in_host() { docker exec -i "$HOST_NAME" "$@"; }

panel_url() {
    if [ -n "${CODESPACE_NAME:-}" ] && [ -n "${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-}" ]; then
        printf 'https://%s-%s.%s/' "$CODESPACE_NAME" "$1" "$GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN"
    else
        printf 'https://localhost:%s/' "$1"
    fi
}
