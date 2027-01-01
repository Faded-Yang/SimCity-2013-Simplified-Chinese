@echo off
chcp 65001 >nul
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0PatchTool.ps1" -Action uninstall %*
set "CODE=%ERRORLEVEL%"
echo.
if not "%CODE%"=="0" echo The uninstaller did not complete. Read the messages above.
pause
exit /b %CODE%
