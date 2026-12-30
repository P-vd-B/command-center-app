@echo off
rem Laat je pc luisteren naar "Hey Jarvis", nu en voortaan na het inloggen.
set "PYW=%USERPROFILE%\Hey Jarvis\python\Scripts\pythonw.exe"
set "SCRIPT=%~dp0hulp\hey-jarvis.pyw"
set "LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Hey Jarvis.lnk"
if not exist "%PYW%" (
  echo De herkenner staat niet op deze pc. Vraag Claude om hem opnieuw te installeren.
  pause
  exit /b 1
)
powershell -NoProfile -Command "$q=[char]34;$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:LNK);$s.TargetPath=$env:PYW;$s.Arguments=$q+$env:SCRIPT+$q;$s.WorkingDirectory=$env:USERPROFILE;$s.Save()"
start "" "%PYW%" "%SCRIPT%"
echo.
echo Klaar! Zeg "Hey Jarvis" en het Command Center gaat open.
echo Het ronde icoontje naast de klok laat zien dat je pc luistert.
timeout /t 6 >nul
