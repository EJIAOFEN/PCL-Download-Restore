@echo off
chcp 65001 >nul
setlocal
set "CFG=%APPDATA%\PCL\config.json"

echo PCL下载功能恢复
echo https://github.com/EJIAOFEN/PCL-Download-Restore/

if not exist "%CFG%" (
    echo [错误] 未找到配置文件：%CFG%
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=Join-Path $env:APPDATA 'PCL\config.json'; $c=[IO.File]::ReadAllText($p); if($c -match 'DeveloperKey'){Write-Host '[跳过] 配置已存在。'; exit 0}; $i=$c.IndexOf('{'); if($i -lt 0){Write-Host '[错误] 未找到 {，文件格式异常。'; exit 1}; $q=[char]34; $ins=$q+'DeveloperKey'+$q+': '+$q+'chWEVLORmebwz224CTj9qIynxPh7ab3b'+$q; if(-not $c.Substring($i+1).TrimStart().StartsWith('}')){$ins=$ins+','}; $new=$c.Substring(0,$i+1)+$ins+$c.Substring($i+1); Copy-Item -LiteralPath $p -Destination ($p+'.bak') -Force; [IO.File]::WriteAllText($p,$new,(New-Object Text.UTF8Encoding($false))); Write-Host '[完成] 已添加配置，原文件已备份为 config.json.bak'"

if errorlevel 1 (
    echo.
    echo 操作失败，如上。
    pause
    exit /b 1
)
echo 请按任意键继续. . .
pause >nul

rem 唤起Powershell并对%APPDATA%\PCL\config.json添加特定DeveloperKey以使PCL进入特定模式，此时的PCL包含下载功能。
