#!/usr/bin/env bash
# What to open and how to sign in, printed whenever a terminal attaches.
set -uo pipefail
. "$(dirname "$0")/common.sh"
s=$(get_status)
echo
say "HiTechCloud Panel demo - state: $s"
case "$s" in
    ready)
        . "$STATE/credentials"
        echo "  HiTechCloud Panel (user)   $(panel_url "$USER_PORT")   $DEMO_USER / $PASSWORD"
        echo "  HiTechAdmin (admin)        $(panel_url "$ADMIN_PORT")   $ADMIN_USER / $PASSWORD"
        echo "  The certificate is self-signed; the PORTS tab opens both."
        echo "  Demo credentials, for this Codespace only. Stop or delete the Codespace when you are done." ;;
    installing|downloading|starting-host|looking-for-release)
        echo "  Still installing. Follow it with: tail -f $STATE/setup.log" ;;
    no-release)
        echo "  No public panel release yet. The browser demo: https://demo.panel.hitechcloud.vn" ;;
    *)
        echo "  Run: bash .devcontainer/scripts/setup.sh   (log: $STATE/setup.log)"
        echo "  The browser demo: https://demo.panel.hitechcloud.vn" ;;
esac
echo
exit 0
