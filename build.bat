@echo off
REM ARC OS full build: 64-bit kernel + ring-3 shell + multiboot boot image.
setlocal
cd /d "%~dp0"

set "PYTHON="
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" set "PYTHON=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if not defined PYTHON for /f "delims=" %%i in ('where python 2^>nul') do set "PYTHON=%%i" & goto :py_found
:py_found
if not defined PYTHON set "PYTHON=python"

echo === ARC OS Full Build ===
"%PYTHON%" tools\build_kernel.py %*
if errorlevel 1 (
    echo.
    echo BUILD FAILED
    exit /b 1
)

echo.
echo Build complete: %CD%\os.elf
exit /b 0
