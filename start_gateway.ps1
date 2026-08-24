# OpenMask gateway launcher (Windows / PowerShell)
# Requires the new-api binary (https://github.com/QuantumNous/new-api).
# Place new-api.exe next to this script, or put it on PATH.
$port = if ($env:OPENMASK_PORT) { $env:OPENMASK_PORT } else { "3000" }
$logDir = if ($env:OPENMASK_LOG_DIR) { $env:OPENMASK_LOG_DIR } else { ".\logs" }

$bin = $null
foreach ($cand in @(".\new-api.exe", ".\new-api", "new-api", "new-api.exe")) {
  if (Test-Path $cand) { $bin = $cand; break }
}
if (-not $bin) {
  Write-Error "new-api binary not found. Download from https://github.com/QuantumNous/new-api/releases"
  exit 1
}

New-Item -ItemType Directory -Force -Path $logDir | Out-Null
Write-Host "Starting OpenMask gateway on http://127.0.0.1:$port (logs: $logDir)"
& $bin --port $port --log-dir $logDir
