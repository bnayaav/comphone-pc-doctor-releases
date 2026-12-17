# ComPhone PC Doctor installer: irm bnayaav.github.io/comphone-pc-doctor-releases/pc.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$u = 'https://github.com/bnayaav/comphone-pc-doctor-releases/releases/latest/download/ComPhone-PC-Doctor-Setup.exe'
$f = Join-Path $env:TEMP 'ComPhone-PC-Doctor-Setup.exe'
Write-Host 'ComPhone PC Doctor - downloading...' -ForegroundColor Cyan
Invoke-WebRequest -Uri $u -OutFile $f -UseBasicParsing
Unblock-File -LiteralPath $f
Write-Host 'Starting installer...' -ForegroundColor Cyan
Start-Process -FilePath $f -Verb RunAs
