@echo off
powershell.exe -NoProfile -Command "try{$c=New-Object System.Net.WebClient;$r=$c.DownloadString('http://localhost:8765/index.html');echo OK}catch{echo Fail}"
