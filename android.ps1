# ComPhone PC Doctor installer: irm bnayaav.github.io/comphone-pc-doctor-releases/android.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$u = 'https://github.com/bnayaav/comphone-pc-doctor-releases/releases/download/android-latest/ComPhone-Android-Doctor-Setup.exe'
$f = Join-Path $env:TEMP 'ComPhone-Android-Doctor-Setup.exe'
Write-Host 'ComPhone Android Doctor - downloading...' -ForegroundColor Cyan
Invoke-WebRequest -Uri $u -OutFile $f -UseBasicParsing
Unblock-File -LiteralPath $f
Write-Host 'Starting installer...' -ForegroundColor Cyan
Start-Process -FilePath $f -Verb RunAs
