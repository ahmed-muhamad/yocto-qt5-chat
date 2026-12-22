# Shared settings for the meta-chat helper scripts.
# Sourced, not executed.

# Location of the Poky checkout. Override by exporting POKY_DIR.
POKY_DIR="${POKY_DIR:-$HOME/yocto/poky}"

# Build directory created by oe-init-build-env.
BUILD_DIR="${BUILD_DIR:-$POKY_DIR/build}"

# Bridge and TAP interfaces used to connect the two QEMU instances.
BRIDGE="${BRIDGE:-br0}"
BRIDGE_ADDR="${BRIDGE_ADDR:-192.168.10.1/24}"
TAP_SERVER="${TAP_SERVER:-tap0}"
TAP_CLIENT="${TAP_CLIENT:-tap1}"

MAC_SERVER="${MAC_SERVER:-52:54:00:12:34:02}"
MAC_CLIENT="${MAC_CLIENT:-52:54:00:12:34:03}"

require_linux() {
    if [ "$(uname -s)" != "Linux" ]; then
        echo "error: BitBake and runqemu require a Linux host with a case-sensitive filesystem." >&2
        echo "       Detected $(uname -s). Run this inside WSL2 or a Linux VM." >&2
        exit 1
    fi
}

require_poky() {
    if [ ! -f "$POKY_DIR/oe-init-build-env" ]; then
        echo "error: no Poky checkout at '$POKY_DIR'." >&2
        echo "       Set POKY_DIR to the directory holding oe-init-build-env." >&2
        exit 1
    fi
}
