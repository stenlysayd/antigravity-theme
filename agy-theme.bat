@echo off
setlocal EnableExtensions
set "REPO_ROOT=%~dp0"
if "%REPO_ROOT:~-1%"=="\" set "REPO_ROOT=%REPO_ROOT:~0,-1%"
set "CLI_EXE=%REPO_ROOT%\target\release\agy-theme.exe"
set "DAEMON_EXE=%REPO_ROOT%\target\release\agy-theme-daemon.exe"

pushd "%REPO_ROOT%" >nul 2>&1

if not "%~1"=="" goto cli

call :ensure_built
if errorlevel 1 (
    pause
    popd >nul 2>&1
    exit /b 1
)

:menu
cls
echo ============================================================================
echo   Antigravity Custom Theme Engine — Tawa Rust Edition
echo ============================================================================
echo   [1] Pasang tema dan jalankan otomatis saat masuk Windows
echo   [2] Bangun ulang tema
echo   [3] Periksa status daemon dan penggunaan RAM
echo   [4] Verifikasi tema di Antigravity
echo   [5] Lihat daftar tema
echo   [6] Pasang dengan pemantauan perubahan tema
echo   [7] Hentikan daemon sementara
echo   [8] Hapus pemasangan
echo   [9] Kompilasi ulang program Rust
echo   [0] Keluar
echo ============================================================================
set /p "CHOICE=Pilih menu [0-9]: "

if "%CHOICE%"=="1" goto do_install
if "%CHOICE%"=="2" goto do_build
if "%CHOICE%"=="3" goto do_status
if "%CHOICE%"=="4" goto do_verify
if "%CHOICE%"=="5" goto do_themes
if "%CHOICE%"=="6" goto do_watch
if "%CHOICE%"=="7" goto do_stop
if "%CHOICE%"=="8" goto do_uninstall
if "%CHOICE%"=="9" goto do_rebuild_rust
if "%CHOICE%"=="0" goto do_exit

echo [!] Masukkan angka 0 sampai 9.
pause
goto menu

:do_install
"%CLI_EXE%" --root "%REPO_ROOT%" install
echo.
pause
goto menu

:do_build
"%CLI_EXE%" --root "%REPO_ROOT%" build
echo.
pause
goto menu

:do_status
"%CLI_EXE%" --root "%REPO_ROOT%" status
echo.
pause
goto menu

:do_verify
"%CLI_EXE%" --root "%REPO_ROOT%" verify
echo.
pause
goto menu

:do_themes
"%CLI_EXE%" --root "%REPO_ROOT%" themes
echo.
pause
goto menu

:do_watch
"%CLI_EXE%" --root "%REPO_ROOT%" install --watch-themes
echo.
pause
goto menu

:do_stop
"%CLI_EXE%" --root "%REPO_ROOT%" stop
echo.
pause
goto menu

:do_uninstall
"%CLI_EXE%" --root "%REPO_ROOT%" uninstall
echo.
pause
goto menu

:do_rebuild_rust
where cargo >nul 2>&1
if errorlevel 1 (
    echo [!] Instal Rust dari rustup.rs lalu buka ulang terminal.
    pause
    goto menu
)
"%CLI_EXE%" --root "%REPO_ROOT%" stop >nul 2>&1
powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "Stop-ScheduledTask -TaskName 'AntigravityCustomTheme' -ErrorAction SilentlyContinue" >nul 2>&1
timeout /t 1 /nobreak >nul
echo [Build] Kompilasi ulang (cargo build --release --locked)...
cargo build --release --locked
if errorlevel 1 (
    echo [Loi] Kompilasi gagal!
) else (
    echo [OK] Kompilasi berhasil!
)
echo.
pause
goto menu

:do_exit
popd >nul 2>&1
exit /b 0

:cli
call :ensure_built
if errorlevel 1 exit /b 1
"%CLI_EXE%" --root "%REPO_ROOT%" %*
set "EXIT_CODE=%errorlevel%"
popd >nul 2>&1
exit /b %EXIT_CODE%

:ensure_built
if exist "%CLI_EXE%" if exist "%DAEMON_EXE%" exit /b 0
where cargo >nul 2>&1
if errorlevel 1 (
    echo [!] Instal Rust dari rustup.rs lalu buka ulang terminal.
    exit /b 1
)
echo [Setup] Kompilasi pertama (cargo build --release --locked)...
cargo build --release --locked
if errorlevel 1 (
    echo [Loi] Kompilasi gagal.
    exit /b 1
)
exit /b 0
