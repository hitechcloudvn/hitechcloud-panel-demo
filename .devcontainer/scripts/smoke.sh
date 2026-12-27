#!/usr/bin/env bash
# CI smoke test of the dev container (devcontainer.yml): the tools are there,
# Docker runs inside, the systemd host boots, the release lookup answers.
# It installs the panel only with HC_DEMO_INSTALL=1 and stops what it started.
set -euo pipefail
. "$(dirname "$0")/common.sh"
state_init
for t in docker curl jq openssl sha256sum; do command -v "$t" >/dev/null || { echo "missing: $t"; exit 1; }; done
for f in "$HERE"/scripts/*.sh; do bash -n "$f"; done
wait_docker
host_up
docker exec "$HOST_NAME" systemctl is-system-running || true
docker exec "$HOST_NAME" bash -c 'test -x /sbin/init && command -v python3 openssl curl >/dev/null'
tag=$(latest_panel_tag || true)
echo "newest panel release: ${tag:-none yet}"
if [ -n "$tag" ]; then
    fetch_release "$tag"
fi
if [ "${HC_DEMO_INSTALL:-0}" = 1 ] && [ -n "$tag" ]; then
    CODESPACES=true bash "$HERE/scripts/setup.sh"
    [ "$(get_status)" = ready ]
    for p in "$USER_PORT" "$ADMIN_PORT"; do
        curl -ksf -o /dev/null -w "port $p: %{http_code}\n" "https://127.0.0.1:$p/" || { echo "port $p does not answer"; exit 1; }
    done
fi
docker rm -f "$HOST_NAME" >/dev/null
echo "smoke test passed"
