#!/usr/bin/env bash
# Installs HiTechCloud Panel from its public, signed release into a systemd
# container inside this Codespace. Runs once, when the Codespace is created
# (postCreateCommand); run it again by hand at any time:
#     bash .devcontainer/scripts/setup.sh
# Outside a Codespace it only prepares, unless HC_DEMO_INSTALL=1.
set -uo pipefail
. "$(dirname "$0")/common.sh"

state_init
exec > >(tee -a "$STATE/setup.log") 2>&1

command -v jq >/dev/null 2>&1 || { sudo apt-get update -qq && sudo apt-get install -y -qq jq >/dev/null; }

if [ "${CODESPACES:-}" != "true" ] && [ "${HC_DEMO_INSTALL:-0}" != 1 ]; then
    say "Not a Codespace: nothing installed. HC_DEMO_INSTALL=1 bash $0 installs here too."
    set_status "skipped"
    exit 0
fi

set_status "looking-for-release"
tag=$(latest_panel_tag)
if [ -z "$tag" ]; then
    set_status "no-release"
    warn "No panel release (panel-v*) is published in ${RELEASES_REPO} yet."
    warn "Meanwhile the browser demo is at https://demo.panel.hitechcloud.vn"
    exit 0
fi

set_status "downloading"
if ! fetch_release "$tag"; then
    set_status "release-not-usable"
    warn "Release $tag could not be used (see above). Nothing was installed."
    exit 0
fi
version=$(cat "$STATE/version")

set_status "starting-host"
wait_docker || { set_status "no-docker"; exit 0; }
host_up || { set_status "no-systemd"; exit 0; }

set_status "installing"
pw="${HC_DEMO_PASSWORD:-Demo-HiTech-2026}"
in_host bash -c "id -u $ADMIN_USER >/dev/null 2>&1 || useradd -m -s /bin/bash $ADMIN_USER; echo '$ADMIN_USER:$pw' | chpasswd"
in_host bash -c "pgrep -f 'http.server $MIRROR_PORT' >/dev/null || (nohup python3 -m http.server $MIRROR_PORT --bind 127.0.0.1 --directory /srv/mirror >/var/log/hc-mirror.log 2>&1 &)"
in_host install -m 755 "/srv/mirror/releases/$version/hitechcloudcli-linux-amd64" /usr/local/sbin/hc-installer
say "installing HiTechCloud Panel $version (15-30 minutes; the log is $STATE/setup.log)"
if in_host env HITECHCLOUD_MIRROR="http://127.0.0.1:$MIRROR_PORT" HITECHCLOUD_VERSION="$version" PANEL_ADMIN_USER="$DEMO_USER" \
        ADMIN_EMAIL="demo@example.com" \
        /usr/local/sbin/hc-installer --direct server-install --version "$version" --username "$ADMIN_USER" \
        --selfsigned --skip-firewall --skip-dns-server --no-waf --skip-requirements --skip-panel-check --no-backup; then
    # One known password for both panels: demo / <pw> and admin / <pw>.
    in_host hitechcloudcli user-password "$DEMO_USER" "$pw" >/dev/null 2>&1 || warn "could not set the password of $DEMO_USER; see /etc/hitechcloud credentials in the container"
    printf 'DEMO_USER=%s\nADMIN_USER=%s\nPASSWORD=%s\n' "$DEMO_USER" "$ADMIN_USER" "$pw" > "$STATE/credentials"
    set_status "ready"
else
    set_status "install-failed"
    warn "The installer stopped. Its output is above and in $STATE/setup.log."
fi
bash "$(dirname "$0")/info.sh"
exit 0
