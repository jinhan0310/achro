@echo off
title ACHRO System

cd /d "%~dp0"

echo [1/3] Updating code...
git pull origin main > nul 2>&1
echo Done.

echo [2/3] Restarting proxy...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":7777 " ^| findstr "LISTENING"') do (
    taskkill /f /pid %%a > nul 2>&1
)
timeout /t 1 /nobreak > nul
start "ACHRO-Proxy" /min cmd /c "cd /d "%~dp0" && python proxy.py"
powershell -nologo -command "for($i=0;$i -lt 15;$i++){try{$r=(New-Object Net.WebClient).DownloadString('http://localhost:7777/ping');if($r -like '*ok*'){Write-Host '[OK] Proxy ready';exit 0}}catch{};Start-Sleep 1};Write-Host '[WARN] Proxy slow'"

echo [3/3] Opening browser...
start "" "https://jinhan0310.github.io/achro/"

timeout /t 3 /nobreak > nul
