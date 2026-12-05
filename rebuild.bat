@echo off
REM Clean rebuild of ARC OS (removes all cached build objects first).
setlocal
cd /d "%~dp0"

set "PYTHON="
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" set "PYTHON=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if not defined PYTHON for /f "delims=" %%i in ('where python 2^>nul') do set "PYTHON=%%i" & goto :py_found
:py_found
if not defined PYTHON set "PYTHON=python"

echo === ARC OS Clean Rebuild ===
"%PYTHON%" tools\build_kernel.py --clean %*
if errorlevel 1 (
    echo.
    echo BUILD FAILED
    exit /b 1
)

echo.
echo Build complete: %CD%\os.elf
exit /b 0
