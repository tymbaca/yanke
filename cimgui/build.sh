#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DCIMGUI_DIR="$SCRIPT_DIR/dcimgui"
DCIMGUI_REV="8e6bfc80880a6a3b8c253e62616da86e079197ed" # v1.93.0

uname_s="$(uname -s)"
uname_m="$(uname -m)"

os=""
arch=""
ext=""
cmake_arch=""
case "$uname_s" in
    Darwin)
        os="macos"
        ext="a"
        case "$uname_m" in
            arm64|aarch64)
                arch="arm64"
                cmake_arch="arm64"
                ;;
            x86_64|amd64)
                arch="x64"
                cmake_arch="x86_64"
                ;;
            *)
                echo "unsupported macOS arch: $uname_m" >&2
                exit 1
                ;;
        esac
        ;;
    Linux)
        os="linux"
        ext="a"
        case "$uname_m" in
            x86_64|amd64)
                arch="x64"
                ;;
            aarch64|arm64)
                arch="arm64"
                ;;
            *)
                echo "unsupported Linux arch: $uname_m" >&2
                exit 1
                ;;
        esac
        ;;
    MINGW*|MSYS*|CYGWIN*|Windows_NT)
        os="windows"
        ext="lib"
        case "$uname_m" in
            x86_64|amd64)
                arch="x64"
                ;;
            aarch64|arm64)
                arch="arm64"
                ;;
            *)
                echo "unsupported Windows arch: $uname_m" >&2
                exit 1
                ;;
        esac
        ;;
    *)
        echo "unsupported OS: $uname_s" >&2
        exit 1
        ;;
esac

OUT="$SCRIPT_DIR/libimgui_${os}_${arch}.${ext}"
BUILD_DIR="$DCIMGUI_DIR/build-${os}-${arch}"

if [ ! -d "$DCIMGUI_DIR/.git" ]; then
    if [ -e "$DCIMGUI_DIR" ]; then
        echo "error: $DCIMGUI_DIR exists but is not a git repository" >&2
        exit 1
    fi
    git clone https://github.com/floooh/dcimgui.git "$DCIMGUI_DIR"
fi

git -C "$DCIMGUI_DIR" fetch --depth 1 origin "$DCIMGUI_REV" 2>/dev/null || true
git -C "$DCIMGUI_DIR" checkout --detach "$DCIMGUI_REV"

cmake_args=(
    -S "$DCIMGUI_DIR"
    -B "$BUILD_DIR"
    -DCMAKE_BUILD_TYPE=Release
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
    -DBUILD_SHARED_LIBS=OFF
)
if [ "$os" = "macos" ]; then
    cmake_args+=("-DCMAKE_OSX_ARCHITECTURES=$cmake_arch")
fi

cmake "${cmake_args[@]}"
cmake --build "$BUILD_DIR" --target imgui-docking --config Release

SRC_LIB=""
for candidate in \
    "$BUILD_DIR/libimgui-docking.a" \
    "$BUILD_DIR/imgui-docking.lib" \
    "$BUILD_DIR/libimgui-docking.lib" \
    "$BUILD_DIR/Release/imgui-docking.lib" \
    "$BUILD_DIR/Release/libimgui-docking.lib" \
    "$BUILD_DIR/Release/imgui-docking.a"; do
    if [ -f "$candidate" ]; then
        SRC_LIB="$candidate"
        break
    fi
done

if [ -z "$SRC_LIB" ]; then
    SRC_LIB="$(find "$BUILD_DIR" -maxdepth 4 -type f \
        \( -name 'libimgui-docking.a' -o -name 'imgui-docking.lib' -o -name 'libimgui-docking.lib' \) \
        | head -n 1)"
fi

if [ -z "$SRC_LIB" ]; then
    echo "error: built library not found in $BUILD_DIR" >&2
    exit 1
fi

cp "$SRC_LIB" "$OUT"
echo "built $OUT"
