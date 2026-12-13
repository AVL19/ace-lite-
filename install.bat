@echo off
setlocal EnableDelayedExpansion
title ACE Lite (Standalone CLI) Installer
echo ==========================================
echo   Installing ACE Lite (Standalone CLI)
echo ==========================================
echo.
set "PY_CMD=python"
python -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>&1
if errorlevel 1 (
    py -3 -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>&1
    if not errorlevel 1 (
        set "PY_CMD=py -3"
    ) else (
        echo [1/3] Python 3.10+ not found. Installing Python 3.13...
        where winget >nul 2>&1
        if not errorlevel 1 (
            winget install -e --id Python.Python.3.13 --silent --accept-package-agreements --accept-source-agreements
        )
        python -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>&1
        if errorlevel 1 (
            set "PY_URL=https://www.python.org/ftp/python/3.13.18/python-3.13.18-amd64.exe"
            if /I "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "PY_URL=https://www.python.org/ftp/python/3.13.18/python-3.13.18-arm64.exe"
            set "PY_INST=%TEMP%\python-3.13.18-installer.exe"
            powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '!PY_URL!' -OutFile '!PY_INST!'"
            if not exist "!PY_INST!" (
                echo [ERROR] Failed to download Python installer.
                pause
                exit /b 1
            )
            start /wait "" "!PY_INST!" /quiet InstallAllUsers=0 PrependPath=1 Include_pip=1 Include_test=0
            del "!PY_INST!" >nul 2>&1
        )
        for /f "usebackq tokens=*" %%P in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','User') + ';' + [Environment]::GetEnvironmentVariable('Path','Machine')"`) do set "PATH=%%P;%PATH%"
    )
) else (
    echo [1/3] Python 3.10+ already installed.
)
set "INSTALL_DIR=%~dp0"
if "%INSTALL_DIR:~-1%"=="\" set "INSTALL_DIR=%INSTALL_DIR:~0,-1%"
echo [2/3] Adding ACE Lite folder to User PATH...
powershell -NoProfile -Command "$p = [Environment]::GetEnvironmentVariable('Path','User'); if ($p -notlike '*%INSTALL_DIR%*') { [Environment]::SetEnvironmentVariable('Path', ($p.TrimEnd(';') + ';%INSTALL_DIR%'), 'User') }"
echo [3/3] Creating Desktop shortcut (ACE Lite)...
powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut([Environment]::GetFolderPath('Desktop') + '\ACE Lite.lnk'); $s.TargetPath = '%INSTALL_DIR%\ace.cmd'; $s.WorkingDirectory = '%INSTALL_DIR%'; $s.Description = 'Launch ACE Lite CLI'; $s.Save()"
echo.
echo ==========================================
echo   ACE Lite installed! (< 0.1 MB)
echo ==========================================
set "LAUNCH=Y"
set /p "LAUNCH=Do you want to open ACE Lite now? [Y/n]: "
if /I not "%LAUNCH%"=="N" (
    start "" cmd /k ""%INSTALL_DIR%\ace.cmd""
)
