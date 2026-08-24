# OpenMask pure-Python 网关启动器 (Windows / PowerShell)
# 用法: .\start_python.ps1 [-Config openmask.json]
param(
  [string]$Config = "openmask.example.json"
)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
python openmask.py --config $Config
