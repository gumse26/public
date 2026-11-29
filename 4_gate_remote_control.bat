@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem gate.remote.control -- удалённое обслуживание машины через очередь GATE.
rem Очередь и токен указаны явно; сервер очередей задавать ключом --url обязательно,
rem иначе берётся адрес из сборки и очередь не работает.
set GATE=http://gate.gumse.ru:47005
echo gate.remote.control: queue remote_FAB-WS-8.lp.ru, server %GATE%
gate.remote.control.exe --url %GATE% --queue remote_FAB-WS-8.lp.ru --token 98phnfqo348gf43q4pgvcss
pause