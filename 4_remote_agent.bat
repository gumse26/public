@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Remote-management agent (separate project ..\remote_agent).
rem The GATE server address is mandatory: without --url the agent uses the example
rem address from the build (http://gate.example.ru:47005) and the queue does not work.
rem The agent does NOT start the gateway host (gate.1c.addin.proxy.exe) any more:
rem start the gateway separately (shortcut, tray mode or 2_gateway_queue.bat).
set GATE=http://gate.gumse.ru:47005
echo remote_agent: queue remote_FAB-WS-8.lp.ru, server %GATE%
remote_agent.exe --url %GATE% --queue remote_FAB-WS-8.lp.ru --token 98phnfqo348gf43q4pgvcss
pause