@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Start with no arguments: server http://gate.gumse.ru:47005, queue name from the user
rem settings or generated as remote_<PC>.lp.ru, access token = queue name.
rem Settings: HKEY_CURRENT_USER\Software\gate.piot\gate.remote.control (url, queue, token).
echo gate.remote.control: settings from registry or generated
gate.remote.control.exe
pause