# Starts the HRM production server in the background on port 3002 (used by the
# "HRM Server" scheduled task at logon). Logs go to data\server.log.
# Run `npm run build` first after pulling code changes.
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath 'D:\myprojects\hrm'

$port = 3002
if (Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue) { exit 0 }

$log = Join-Path $PWD 'data\server.log'
"`n=== $(Get-Date -Format s) starting HRM on port $port ===" | Out-File -FilePath $log -Append -Encoding utf8
Start-Process -FilePath 'cmd.exe' `
  -ArgumentList '/c', "npx next start -p $port >> `"$log`" 2>&1" `
  -WorkingDirectory $PWD -WindowStyle Hidden
