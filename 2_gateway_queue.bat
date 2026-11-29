@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Gateway in GATE queue mode, no tray icon (working mode: receipts are fiscal)...
echo For the tray icon (tray + settings form + queue) run gate.atol.piot.exe without keys.
gate.atol.piot.exe --no-tray --no-dry-run --allow-fiscal
pause
