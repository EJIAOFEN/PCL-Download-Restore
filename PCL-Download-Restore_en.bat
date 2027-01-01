@echo off
setlocal
set "CFG=%APPDATA%\PCL\config.json"

echo PCL Download Restore
echo https://github.com/EJIAOFEN/PCL-Download-Restore/

if not exist "%CFG%" (
    echo [ERROR] Config file not found: %CFG%
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=Join-Path $env:APPDATA 'PCL\config.json'; $c=[IO.File]::ReadAllText($p); if($c -match 'DeveloperKey'){Write-Host '[SKIP] DeveloperKey already exists, nothing to do.'; exit 0}; $i=$c.IndexOf('{'); if($i -lt 0){Write-Host '[ERROR] ''{'' not found, invalid file format.'; exit 1}; $q=[char]34; $ins=$q+'DeveloperKey'+$q+': '+$q+'chWEVLORmebwz224CTj9qIynxPh7ab3b'+$q; if(-not $c.Substring($i+1).TrimStart().StartsWith('}')){$ins=$ins+','}; $new=$c.Substring(0,$i+1)+$ins+$c.Substring($i+1); Copy-Item -LiteralPath $p -Destination ($p+'.bak') -Force; [IO.File]::WriteAllText($p,$new,(New-Object Text.UTF8Encoding($false))); Write-Host '[DONE] DeveloperKey added. Original file backed up as config.json.bak'"

if errorlevel 1 (
    echo.
    echo Operation failed, see message above.
    pause
    exit /b 1
)
pause

rem Invoke PowerShell to add a specific DeveloperKey to %APPDATA%\PCL\config.json, causing PCL to enter a specific mode in which the download function is available.
