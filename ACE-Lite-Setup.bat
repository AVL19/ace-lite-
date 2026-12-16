@echo off
setlocal
title ACE Lite (Standalone CLI) Setup
echo Downloading ACE Lite (< 0.1 MB)...
set "TARGET=%LocalAppData%\ACE-Lite"
if not exist "%TARGET%" mkdir "%TARGET%"
set "BASE=[https://raw.githubusercontent.com/AVL19/ace-lite-/main](https://raw.githubusercontent.com/AVL19/ace-lite-/main)"
powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; foreach ($f in 'ace','ace.cmd','install.bat','uninstall.bat','version.json') { Invoke-WebRequest -Uri ('%BASE%/' + $f) -OutFile ('%TARGET%\' + $f) }"
if not exist "%TARGET%\install.bat" (
    echo [ERROR] Download failed. Check your internet connection.
    pause
    exit /b 1
)
call "%TARGET%\install.bat"
