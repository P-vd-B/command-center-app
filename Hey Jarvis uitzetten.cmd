@echo off
rem Stopt het luisteren naar "Hey Jarvis" en haalt het uit je Opstarten-map.
set "PYW=%USERPROFILE%\Hey Jarvis\python\Scripts\pythonw.exe"
if exist "%PYW%" start "" /wait "%PYW%" "%~dp0hulp\hey-jarvis.pyw" --stop
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Hey Jarvis.lnk" 2>nul
echo.
echo Klaar. Je pc luistert niet meer naar "Hey Jarvis".
timeout /t 4 >nul
