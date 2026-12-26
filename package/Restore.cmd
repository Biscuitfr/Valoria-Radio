@echo off
setlocal
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -STA -ExecutionPolicy RemoteSigned -File "%~dp0Valoria.ps1" -Restore
set "result=%ERRORLEVEL%"
pause
exit /b %result%
