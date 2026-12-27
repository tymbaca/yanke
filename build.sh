#!/usr/bin/env bash
set -euo pipefail

YANKE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CIMGUI_DIR="$YANKE_DIR/imgui"
DCIMGUI_DIR="$CIMGUI_DIR/dcimgui"
DCIMGUI_REV="8e6bfc80880a6a3b8c253e62616da86e079197ed" # v1.93.0

SOKOL_DIR="$YANKE_DIR/sokol/sokol"
SOKOL_IMGUI_DIR="$SOKOL_DIR/imgui"

uname_s="$(uname -s)"
uname_m="$(uname -m)"

os=""
arch=""
ext=""
backend=""
cmake_arch=""
case "$uname_s" in
    Darwin)
        os="macos"
        ext="a"
        backend="metal"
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
        backend="gl"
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
        backend="d3d11"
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

OUT="$CIMGUI_DIR/libimgui_${os}_${arch}.${ext}"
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
    -DCMAKE_CXX_FLAGS=-DIMGUI_DISABLE_OBSOLETE_FUNCTIONS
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

to_win_path() {
    if command -v cygpath >/dev/null 2>&1; then
        cygpath -m "$1"
    else
        printf '%s' "$1"
    fi
}

build_sokol_imgui() {
    local variant="$1"
    local src="$SOKOL_DIR/c/sokol_imgui.c"
    local obj="$BUILD_DIR/sokol_imgui_${variant}.o"
    local out="$SOKOL_IMGUI_DIR/sokol_imgui_${os}_${arch}_${backend}_${variant}.${ext}"

    case "$os" in
        macos)
            local flags=(
                -c -x objective-c -arch "$cmake_arch"
                -DIMPL -DSOKOL_METAL -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS
                -I "$SOKOL_DIR/c"
                -I "$DCIMGUI_DIR/src-docking"
            )
            if [ "$variant" = "debug" ]; then
                flags+=(-g)
            else
                flags+=(-O2 -DNDEBUG)
            fi
            clang "${flags[@]}" "$src" -o "$obj"
            ar rcs "$out" "$obj"
            ;;
        linux)
            local cc_bin="${CC:-cc}"
            local ar_bin="${AR:-ar}"
            local flags=(
                -pthread -fPIC -c
                -DIMPL -DSOKOL_GLCORE -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS
                -I "$SOKOL_DIR/c"
                -I "$DCIMGUI_DIR/src-docking"
            )
            if [ "$variant" = "debug" ]; then
                flags+=(-g)
            else
                flags+=(-O2 -DNDEBUG)
            fi
            "$cc_bin" "${flags[@]}" "$src" -o "$obj"
            "$ar_bin" rcs "$out" "$obj"
            ;;
        windows)
            if ! command -v cl >/dev/null 2>&1; then
                echo "error: Windows build needs MSVC cl/lib in PATH (run from a Developer Command Prompt)" >&2
                exit 1
            fi
            local cl_flags=(/nologo /c /DIMPL /DSOKOL_D3D11 /DIMGUI_DISABLE_OBSOLETE_FUNCTIONS)
            if [ "$variant" = "debug" ]; then
                cl_flags+=(/D_DEBUG /Z7)
            else
                cl_flags+=(/O2 /DNDEBUG)
            fi
            cl "${cl_flags[@]}" \
                "/I$(to_win_path "$SOKOL_DIR/c")" \
                "/I$(to_win_path "$DCIMGUI_DIR/src-docking")" \
                "$(to_win_path "$src")" \
                "/Fo$(to_win_path "$obj")"
            lib /nologo "/OUT:$(to_win_path "$out")" "$(to_win_path "$obj")"
            ;;
    esac

    echo "built $out"
}

for variant in debug release; do
    build_sokol_imgui "$variant"
done

# sokol clibs (gfx, app, glue, log, ...)
case "$uname_s" in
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
        echo "unsupported OS: $uname_s" >&2
        exit 1
        ;;
esac

echo "built imgui and sokol"
