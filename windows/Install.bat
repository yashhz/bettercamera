@echo off
rem Mirror Cam installer
rem What this does, in plain words:
rem   1. Copies index.html and MirrorCam.ico into %LOCALAPPDATA%\MirrorCam
rem   2. Makes a "Mirror Cam" shortcut on your Desktop and in the Start menu
rem   3. The shortcut opens the app in Microsoft Edge (or Chrome) as its own window
rem Nothing is downloaded and nothing runs in the background.

setlocal
set "SRC=%~dp0"
set "DEST=%LOCALAPPDATA%\MirrorCam"

if not exist "%SRC%index.html" (
  echo Please extract the zip first, then run Install.bat from the extracted folder.
  pause
  exit /b 1
)

echo Installing Mirror Cam...
if not exist "%DEST%" mkdir "%DEST%"
copy /y "%SRC%index.html" "%DEST%\index.html" >nul
copy /y "%SRC%MirrorCam.ico" "%DEST%\MirrorCam.ico" >nul
copy /y "%SRC%Uninstall.bat" "%DEST%\Uninstall.bat" >nul

rem Find Microsoft Edge, or Google Chrome if Edge is missing
set "PF86=%ProgramFiles(x86)%"
set "BROWSER="
for %%B in (
  "%PF86%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
  "%LOCALAPPDATA%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%PF86%\Google\Chrome\Application\chrome.exe"
  "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
) do if not defined BROWSER if exist "%%~B" set "BROWSER=%%~B"

if not defined BROWSER (
  echo Microsoft Edge or Google Chrome is needed. Install one and run this again.
  pause
  exit /b 1
)

rem Make the shortcuts and open the app. The app runs in its own separate browser profile
rem (%LOCALAPPDATA%\MirrorCam\profile), so your normal Edge or Chrome is not affected.
rem Flags used: --use-fake-ui-for-media-stream approves the camera without asking, only inside
rem this app's own profile. The three --disable-background flags keep recording smooth when
rem the window is minimised. --disable-extensions stops browser extensions from loading or
rem opening their welcome pages in this app window.
powershell -NoProfile -Command ^
  "$d = $env:DEST; $q = [char]34;" ^
  "$url = ([Uri](Join-Path $d 'index.html')).AbsoluteUri;" ^
  "$flags = '--app=' + $q + $url + $q + ' --user-data-dir=' + $q + (Join-Path $d 'profile') + $q + ' --use-fake-ui-for-media-stream --disable-background-timer-throttling --disable-renderer-backgrounding --disable-backgrounding-occluded-windows --disable-extensions --disable-sync --no-first-run --no-default-browser-check --window-size=1280,820';" ^
  "$shell = New-Object -ComObject WScript.Shell;" ^
  "foreach ($folder in @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('Programs'))) {" ^
  "  $s = $shell.CreateShortcut((Join-Path $folder 'Mirror Cam.lnk'));" ^
  "  $s.TargetPath = $env:BROWSER; $s.Arguments = $flags; $s.IconLocation = (Join-Path $d 'MirrorCam.ico');" ^
  "  $s.WorkingDirectory = $d; $s.Description = 'Mirror Cam'; $s.Save() };" ^
  "Start-Process -FilePath $env:BROWSER -ArgumentList $flags"

if errorlevel 1 (
  echo Could not create the shortcuts.
  pause
  exit /b 1
)

echo Done. Mirror Cam is on your Desktop and in the Start menu.
echo Tip: right click the Desktop icon and choose Pin to taskbar.
timeout /t 3 >nul
