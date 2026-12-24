#!/usr/bin/env bash
# Usage: ./qmk.sh setup | build | compiledb | flash
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
KB=handwired/tractyl_manuform/5x6_right/elite_c
KM=myrtar
QMK_TAG=0.23.9
TOOLS="$HOME/.local/share/qmk-tools"
export PATH="$HOME/.local/bin:$TOOLS/toolchain/bin:$TOOLS/flashutils:$PATH"
export QMK_HOME="$PWD/qmk_firmware" SKIP_GIT=yes

setup() {
    if [ ! -d qmk_firmware/.git ]; then
        git clone --depth 1 --branch "$QMK_TAG" https://github.com/qmk/qmk_firmware.git qmk_firmware
        git -C qmk_firmware submodule update --init --depth 1 lib/lufa lib/vusb lib/printf
    fi
    # QMK builds the keyboard straight from this repo.
    local dst=qmk_firmware/keyboards/handwired/tractyl_manuform
    if [ ! -L "$dst" ]; then
        rm -rf "$dst"
        ln -s ../../../keyboards/handwired/tractyl_manuform "$dst"
    fi
}

setup
cd qmk_firmware
case "${1:-build}" in
    setup) ;;
    build) qmk compile -kb "$KB" -km "$KM" ;;
    compiledb)
        qmk compile --compiledb -kb "$KB" -km "$KM"
        # Full compiler path, so the editor's clangd can find the AVR headers.
        sed -i "s#\"avr-gcc #\"$TOOLS/toolchain/bin/avr-gcc #" compile_commands.json
        ;;
    flash) qmk flash -kb "$KB" -km "$KM" ;;
    *) echo "usage: $0 setup|build|compiledb|flash" >&2; exit 2 ;;
esac
