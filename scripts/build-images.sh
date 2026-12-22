#!/usr/bin/env bash
# Build chat-server-image and chat-client-image with BitBake.
# Pass --clean to run cleansstate on both applications first.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=common.sh
. "$SCRIPT_DIR/common.sh"

require_linux
require_poky

CLEAN=0
[ "${1:-}" = "--clean" ] && CLEAN=1

cd "$POKY_DIR"
# oe-init-build-env is not set -u safe, so relax while sourcing it.
set +u
# shellcheck disable=SC1091
. "./oe-init-build-env" "$BUILD_DIR"
set -u

if [ "$CLEAN" -eq 1 ]; then
    bitbake -c cleansstate chat-server chat-client
fi

bitbake chat-server-image chat-client-image

echo
echo "Images in $BUILD_DIR/tmp/deploy/images/qemux86-64:"
ls -1 "$BUILD_DIR"/tmp/deploy/images/qemux86-64/*.ext4 2>/dev/null || \
    echo "  (no .ext4 found)"
