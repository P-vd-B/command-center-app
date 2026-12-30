@echo off
rem Zet een snelkoppeling in je Opstarten-map, zodat het dashboard opent zodra je inlogt.
set "TARGET=%~dp0Start dashboard.cmd"
set "LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Command Center.lnk"
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut('%LNK%');$s.TargetPath='%TARGET%';$s.WorkingDirectory='%~dp0';$s.WindowStyle=7;$s.Save()"
echo.
echo Klaar! Het Command Center start voortaan automatisch bij het inloggen.
call "%TARGET%"
timeout /t 3 >nul
