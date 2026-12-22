@echo off
rem Open the EP.2 kiosk full screen, offline, with music allowed to start right away
set "PAGE=%~dp0index.html"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
start "" "%CHROME%" --kiosk --autoplay-policy=no-user-gesture-required "%PAGE%"
