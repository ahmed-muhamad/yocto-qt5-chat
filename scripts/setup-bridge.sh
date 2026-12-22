#!/usr/bin/env bash
# Create the bridge and the two TAP interfaces that link the server and client
# QEMU instances onto 192.168.10.0/24. Run once per boot; needs root.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=common.sh
. "$SCRIPT_DIR/common.sh"

require_linux

if [ "$(id -u)" -ne 0 ]; then
    echo "error: must run as root (try: sudo \"$0\")" >&2
    exit 1
fi

if ! ip link show "$BRIDGE" >/dev/null 2>&1; then
    ip link add "$BRIDGE" type bridge
    ip addr add "$BRIDGE_ADDR" dev "$BRIDGE"
fi
ip link set "$BRIDGE" up

for tap in "$TAP_SERVER" "$TAP_CLIENT"; do
    if ! ip link show "$tap" >/dev/null 2>&1; then
        ip tuntap add "$tap" mode tap
    fi
    ip link set "$tap" master "$BRIDGE"
    ip link set "$tap" up
done

echo "Bridge '$BRIDGE' is up at $BRIDGE_ADDR with $TAP_SERVER and $TAP_CLIENT attached."
ip -brief addr show "$BRIDGE"
