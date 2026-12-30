@echo off
rem Opent het Command Center als eigen venster (zonder adresbalk) in Microsoft Edge
start "" msedge --app="file:///%~dp0index.html" --start-maximized --autoplay-policy=no-user-gesture-required --user-data-dir="%LOCALAPPDATA%\BrentDashboard"
