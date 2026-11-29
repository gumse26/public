@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Запуск агента БЕЗ аргументов.
rem   адрес сервера очередей: http://gate.gumse.ru:47005 (по умолчанию)
rem   имя очереди:  из настроек пользователя, а если их нет — генерируется
rem                 remote_<имя компьютера>.lp.ru и сохраняется
rem   токен доступа: если не задан, совпадает с именем очереди
rem Настройки лежат в реестре: HKEY_CURRENT_USER\Software\gate.piot\remote_agent
rem   (строковые значения url, queue, token). Чтобы получить новое имя очереди:
rem   remote_agent.exe --new-queue
echo remote_agent: настройки берутся из реестра пользователя или генерируются
remote_agent.exe
pause