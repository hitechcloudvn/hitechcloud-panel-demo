#!/usr/bin/env bash
# Every start of the Codespace: bring the panel's container back up.
set -uo pipefail
. "$(dirname "$0")/common.sh"
state_init
case "$(get_status)" in
    ready|install-failed|installing)
        wait_docker && host_up >/dev/null 2>&1 || warn "the panel container did not start; run: bash .devcontainer/scripts/setup.sh" ;;
esac
exit 0
