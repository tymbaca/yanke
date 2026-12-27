#!/usr/bin/env bash
set -euo pipefail

YANKE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOKOL_DIR="$YANKE_DIR/sokol/sokol"

"$YANKE_DIR/build_cimgui.sh"

case "$(uname -s)" in
    Darwin)
        (cd "$SOKOL_DIR" && bash build_clibs_macos.sh)
        ;;
    Linux)
        (cd "$SOKOL_DIR" && bash build_clibs_linux.sh)
        ;;
    MINGW*|MSYS*|CYGWIN*|Windows_NT)
        (cd "$SOKOL_DIR" && cmd //c build_clibs_windows.cmd)
        ;;
    *)
        echo "unsupported OS: $(uname -s)" >&2
        exit 1
        ;;
esac

echo "built imgui and sokol"
