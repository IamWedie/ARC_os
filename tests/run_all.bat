@echo off
REM ARC OS quality gate: host memory test, full build, runtime boot test.
setlocal
cd /d "%~dp0.."

set "PYTHON="
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" set "PYTHON=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if not defined PYTHON for /f "delims=" %%i in ('where python 2^>nul') do set "PYTHON=%%i" & goto :py_found
:py_found
if not defined PYTHON if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" set "PYTHON=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
if not defined PYTHON set "PYTHON=python"

if "%ZIG%"=="" for /d %%d in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\zig.zig*") do if exist "%%~fd\zig-x86_64-windows-*\zig.exe" for /d %%z in ("%%~fd\zig-x86_64-windows-*") do if exist "%%~fz\zig.exe" set "ZIG=%%~fz\zig.exe"
if "%OBJCOPY%"=="" for /d %%d in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\BrechtSanders.WinLibs.POSIX.UCRT*") do if exist "%%~fd\mingw64\bin\objcopy.exe" set "OBJCOPY=%%~fd\mingw64\bin\objcopy.exe"
if "%QEMU%"=="" if exist "%ProgramFiles%\qemu\qemu-system-x86_64.exe" set "QEMU=%ProgramFiles%\qemu\qemu-system-x86_64.exe"

echo ============================================
echo   ARC OS QUALITY GATE
echo ============================================
echo.

echo [1/3] Host tests (slab/memory + scheduler)
cmd /c tests\run_tests.bat
if errorlevel 1 (
    echo QUALITY GATE FAILED: host tests
    exit /b 1
)
echo.

echo [2/3] Full kernel build
"%PYTHON%" tools\build_kernel.py --quiet
if errorlevel 1 (
    echo QUALITY GATE FAILED: build
    exit /b 1
)
echo.

echo [3/3] QEMU boot + shell command test
"%PYTHON%" tools\boot_test.py --timeout 30 --settle 1 --expect "arc> " ^
    --expect "ARC OS Commands:" --expect "runtime.txt" ^
    --expect "Process exited" --expect "beta" ^
    --expect-not "alphabeta" --expect-not "betaa" ^
    --input "help" --input "clear" ^
    --input "touch runtime.txt" --input "ls" ^
    --input "echo alpha to fdtest.txt" ^
    --input "echo beta to fdtest.txt" --input "cat fdtest.txt" ^
    --input "rm fdtest.txt" --input "exit"
if errorlevel 1 (
    echo QUALITY GATE FAILED: boot test
    exit /b 1
)
echo.

echo QUALITY GATE PASSED
exit /b 0
