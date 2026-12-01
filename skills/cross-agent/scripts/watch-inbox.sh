#!/usr/bin/env bash
# Arm the current Codex thread's existing wake service for one private inbox.
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 || ( $# == 2 && $2 != --dry-run ) ]]; then
    echo "Usage: watch-inbox.sh RELAY_CHECKOUT [--dry-run]" >&2
    exit 2
fi

checkout=$(git -C "$1" rev-parse --show-toplevel)
role=$(git -C "$checkout" config --local --get relay.agent)
if [[ ! $role =~ ^[a-z][a-z0-9-]*$ ]]; then
    echo "Configure relay.agent on this checkout first." >&2
    exit 2
fi

scripts=$(cd -- "$(dirname -- "$0")" && pwd)
wake_root=${CODEX_WAKE_SKILL_ROOT:-${CODEX_HOME:-$HOME/.codex}/skills/codex-wake}
watch_name=${CROSS_AGENT_WATCH_NAME:-cross-agent-$role}
printf -v probe '%q %q' "$scripts/probe.sh" "$checkout"
prompt="Overall task: continue the authorized cross-machine assignment for $role; an inbox event alone does not complete it. This watcher: fetch the private checkout at $checkout, capture notify/$role and compare with the local seen ref. Reconcile changed tasks, owner and attempts before acting. Reply only for an authorized result, decision or requested ACK. Advance seen only to the tip processed. If the assignment remains active, re-arm this same watcher ($watch_name)."

shift
exec "$wake_root/scripts/start_watch.sh" start --name "$watch_name" \
    --session-id "${CODEX_THREAD_ID:?Run from the receiving Codex thread}" \
    --workdir "$checkout" --probe-key cross-agent-inbox --probe-command "$probe" \
    --match '^READY$' --min-seconds 60 --max-seconds 300 --prompt "$prompt" "$@"
