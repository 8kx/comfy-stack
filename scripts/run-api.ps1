#Requires -Version 5.1
$ErrorActionPreference = "Stop"

$StackRoot = Split-Path -Parent $PSScriptRoot

function Import-DotEnv {
    param([string]$Path)
    if (-not (Test-Path $Path)) { return @{} }
    $vars = @{}
    Get-Content $Path | ForEach-Object {
        if ($_ -match '^\s*#' -or $_ -match '^\s*$') { return }
        if ($_ -match '^\s*([^=]+)=(.*)$') {
            $vars[$Matches[1].Trim()] = $Matches[2].Trim()
        }
    }
    return $vars
}

$dotenv = Import-DotEnv (Join-Path $StackRoot ".env")
$ComfyApp = if ($dotenv["COMFYUI_APP"]) { $dotenv["COMFYUI_APP"] } else { Join-Path $StackRoot "app" }
$Port = if ($dotenv["COMFYUI_PORT"]) { $dotenv["COMFYUI_PORT"] } else { "8188" }
$Python = Join-Path $StackRoot ".venv\Scripts\python.exe"

if (-not (Test-Path $Python)) {
    Write-Error "Venv not found. Run .\scripts\install.ps1 first."
}

Set-Location $ComfyApp
Write-Host "Starting ComfyUI API on http://127.0.0.1:$Port (headless) ..."
& $Python main.py --port $Port --listen 127.0.0.1
