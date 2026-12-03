@echo off
rem Removes the Mirror Cam shortcuts and app files. Your saved videos and photos are not touched.
powershell -NoProfile -Command ^
  "foreach ($folder in @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('Programs'))) {" ^
  "  Remove-Item -LiteralPath (Join-Path $folder 'Mirror Cam.lnk') -ErrorAction SilentlyContinue }"
echo Mirror Cam removed. Your saved videos and photos are untouched.
cd /d "%TEMP%"
start "" /b cmd /c "timeout /t 2 >nul & rmdir /s /q "%LOCALAPPDATA%\MirrorCam""
