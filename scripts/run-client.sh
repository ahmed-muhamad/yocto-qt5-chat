#!/usr/bin/env bash
# Boot chat-client-image under QEMU, attached to the bridge via a TAP interface.
# Inside the guest, log in as root and configure the interface:
#   ip addr add 192.168.10.3/24 dev eth0
#   ip link set eth0 up
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=common.sh
. "$SCRIPT_DIR/common.sh"

require_linux
require_poky

TAP="$TAP_CLIENT"
MAC="$MAC_CLIENT"

if ! ip link show "$TAP" >/dev/null 2>&1; then
    echo "error: '$TAP' does not exist. Run setup-bridge.sh first." >&2
    exit 1
fi

cd "$POKY_DIR"
set +u
# shellcheck disable=SC1091
. "./oe-init-build-env" "$BUILD_DIR"
set -u

exec runqemu chat-client-image nographic \
    qemuparams="-netdev tap,id=net0,ifname=$TAP,script=no,downscript=no \
                -device virtio-net-pci,netdev=net0,mac=$MAC"
