@echo off
setlocal enabledelayedexpansion

rem Builds Windows x64 libraries for yanke: sokol clibs, sokol_imgui and dcimgui.
rem Usage: open cmd anywhere and run build.cmd
rem Needs: Visual Studio Build Tools (MSVC x64 toolchain) and git in PATH.

pushd "%~dp0" || exit /b 1

set "DCIMGUI_DIR=imgui\dcimgui"
set "DCIMGUI_REV=8e6bfc80880a6a3b8c253e62616da86e079197ed"
set "SOKOL_DIR=sokol\sokol"
set "IMGUI_SRC=%DCIMGUI_DIR%\src-docking"
set "OBJ=%DCIMGUI_DIR%\build-windows-x64"

rem --- locate MSVC toolchain if not already in a developer prompt
where cl >nul 2>nul
if errorlevel 1 (
    set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
    if exist "!VSWHERE!" (
        for /f "usebackq tokens=*" %%i in (`"!VSWHERE!" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VS_PATH=%%i"
        if defined VS_PATH if exist "!VS_PATH!\VC\Auxiliary\Build\vcvars64.bat" call "!VS_PATH!\VC\Auxiliary\Build\vcvars64.bat" >nul
    )
)
where cl >nul 2>nul
if errorlevel 1 (
    echo [error] MSVC cl not found. Install Visual Studio Build Tools with "Desktop development with C++" and run again.
    popd
    exit /b 1
)

where git >nul 2>nul
if errorlevel 1 (
    echo [error] git not found in PATH.
    popd
    exit /b 1
)

rem --- dcimgui at pinned revision
if not exist "%DCIMGUI_DIR%\.git" (
    if exist "%DCIMGUI_DIR%" (
        echo [error] %DCIMGUI_DIR% exists but is not a git repository. Remove it and run again.
        popd
        exit /b 1
    )
    git clone https://github.com/floooh/dcimgui.git "%DCIMGUI_DIR%" || (popd & exit /b 1)
)
git -C "%DCIMGUI_DIR%" fetch --depth 1 origin %DCIMGUI_REV% >nul 2>nul
git -C "%DCIMGUI_DIR%" checkout --detach %DCIMGUI_REV% || (popd & exit /b 1)

if exist "%OBJ%" rd /s /q "%OBJ%"
mkdir "%OBJ%" || (popd & exit /b 1)

rem --- 1/3: dcimgui -> imgui\libimgui_windows_x64.lib
echo [1/3] dcimgui
if exist "imgui\libimgui_windows_x64.lib" del /q "imgui\libimgui_windows_x64.lib"
for %%f in (cimgui.cpp cimgui_internal.cpp imgui_demo.cpp imgui_draw.cpp imgui_tables.cpp imgui_widgets.cpp imgui.cpp) do (
    cl /nologo /c /O2 /DNDEBUG /DIMGUI_DISABLE_OBSOLETE_FUNCTIONS /std:c++17 /EHsc /I "%IMGUI_SRC%" "%IMGUI_SRC%\%%f" /Fo"%OBJ%\%%~nf.obj" || (popd & exit /b 1)
)
lib /nologo /OUT:"imgui\libimgui_windows_x64.lib" "%OBJ%\cimgui.obj" "%OBJ%\cimgui_internal.obj" "%OBJ%\imgui_demo.obj" "%OBJ%\imgui_draw.obj" "%OBJ%\imgui_tables.obj" "%OBJ%\imgui_widgets.obj" "%OBJ%\imgui.obj" || (popd & exit /b 1)

rem --- 2/3: sokol_imgui -> sokol\sokol\imgui\sokol_imgui_windows_x64_d3d11_{debug,release}.lib
echo [2/3] sokol_imgui
cl /nologo /c /DIMPL /DSOKOL_D3D11 /DIMGUI_DISABLE_OBSOLETE_FUNCTIONS /D_DEBUG /Z7 /I "%SOKOL_DIR%\c" /I "%IMGUI_SRC%" "%SOKOL_DIR%\c\sokol_imgui.c" /Fo"%OBJ%\sokol_imgui_debug.obj" || (popd & exit /b 1)
lib /nologo /OUT:"%SOKOL_DIR%\imgui\sokol_imgui_windows_x64_d3d11_debug.lib" "%OBJ%\sokol_imgui_debug.obj" || (popd & exit /b 1)
cl /nologo /c /DIMPL /DSOKOL_D3D11 /DIMGUI_DISABLE_OBSOLETE_FUNCTIONS /O2 /DNDEBUG /I "%SOKOL_DIR%\c" /I "%IMGUI_SRC%" "%SOKOL_DIR%\c\sokol_imgui.c" /Fo"%OBJ%\sokol_imgui_release.obj" || (popd & exit /b 1)
lib /nologo /OUT:"%SOKOL_DIR%\imgui\sokol_imgui_windows_x64_d3d11_release.lib" "%OBJ%\sokol_imgui_release.obj" || (popd & exit /b 1)

rem --- 3/3: sokol clibs (gfx, app, glue, log, ...)
echo [3/3] sokol clibs
pushd "%SOKOL_DIR%" || (popd & exit /b 1)
call build_clibs_windows.cmd || (popd & popd & exit /b 1)
popd

popd
echo built imgui and sokol for windows x64
exit /b 0
