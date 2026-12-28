$ErrorActionPreference='Stop'
$log='C:\Users\Zelin\AppData\Local\Temp\topbar-deploy.log'
try {
  Stop-ScheduledTask -TaskName topbar -ErrorAction SilentlyContinue
  Get-Process topbar -ErrorAction SilentlyContinue | Stop-Process -Force
  Start-Sleep -Milliseconds 600
  Copy-Item -LiteralPath 'C:\Users\Zelin\Doubao\chats\2026-12-27\new-chat-1\WinRust\target\release\topbar.exe' -Destination 'C:\Program Files\topbar\topbar.exe' -Force
  Start-ScheduledTask -TaskName topbar
  Start-Sleep -Seconds 2
  $p = Get-Process topbar -ErrorAction SilentlyContinue | Select-Object -First 1
  "OK pid=$($p.Id)" | Set-Content -Path $log -Encoding UTF8
} catch {
  "ERR $($_.Exception.Message)" | Set-Content -Path $log -Encoding UTF8
  exit 1
}
