@echo off
REM ============================================================
REM  FileCast Always-On setup for Windows PC (Display)
REM  1) First open https://taherms.github.io/filecast/ in Edge,
REM     enter your room password, tick "Remember password & role
REM     on this device", tap "This is the PC - Display" once.
REM  2) Then run this file once. It will:
REM     - create a Startup shortcut that opens FileCast full-screen
REM       (Edge kiosk) every time you sign in to Windows
REM     - stop the screen/PC sleeping while plugged in
REM     - launch FileCast now
REM  To undo: delete "FileCast Display" from the Startup folder
REM  (Win+R, type shell:startup) and restore your power settings.
REM ============================================================
setlocal
set "URL=https://taherms.github.io/filecast/"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" (
  echo Microsoft Edge not found. Install Edge or edit this file for Chrome.
  pause
  exit /b 1
)

echo Creating Startup shortcut...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Startup')+'\FileCast Display.lnk');" ^
  "$s.TargetPath='%EDGE%';" ^
  "$s.Arguments='--kiosk %URL% --edge-kiosk-type=fullscreen --no-first-run';" ^
  "$s.Description='FileCast always-on display';" ^
  "$s.Save()"

echo Keeping screen and PC awake while plugged in...
powercfg /change monitor-timeout-ac 0
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0

echo Launching FileCast full-screen now...
start "" "%EDGE%" --kiosk %URL% --edge-kiosk-type=fullscreen --no-first-run

echo.
echo Done. FileCast will open full-screen at every Windows sign-in,
echo remember its password and Display role, and wait for your phone.
echo Exit kiosk with Alt+F4. Close connection in-app with the Close button.
pause
