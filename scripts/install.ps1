#Requires -Version 5.1
$ErrorActionPreference = "Stop"

$StackRoot = Split-Path -Parent $PSScriptRoot
Set-Location $StackRoot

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

$envFile = Join-Path $StackRoot ".env"
if (-not (Test-Path $envFile)) {
    Copy-Item (Join-Path $StackRoot ".env.example") $envFile
    Write-Host "Created .env from .env.example - review COMFY_MODELS_PATH before downloading models."
}

$dotenv = Import-DotEnv $envFile
$ComfyApp = if ($dotenv["COMFYUI_APP"]) { $dotenv["COMFYUI_APP"] } else { Join-Path $StackRoot "app" }
$ModelsPath = if ($dotenv["COMFY_MODELS_PATH"]) { $dotenv["COMFY_MODELS_PATH"] } else { "D:\Models\comfy" }
$VenvPath = Join-Path $StackRoot ".venv"

# --- Clone upstream ComfyUI ---
if (-not (Test-Path (Join-Path $ComfyApp "main.py"))) {
    Write-Host "Cloning ComfyUI into $ComfyApp ..."
    git clone https://github.com/comfyanonymous/ComfyUI.git $ComfyApp
} else {
    Write-Host "ComfyUI already present at $ComfyApp"
}

# --- Python venv ---
if (-not (Test-Path (Join-Path $VenvPath "Scripts\python.exe"))) {
    Write-Host "Creating venv at $VenvPath ..."
    python -m venv $VenvPath
}

$Python = Join-Path $VenvPath "Scripts\python.exe"
$Pip = Join-Path $VenvPath "Scripts\pip.exe"

Write-Host "Installing ComfyUI requirements ..."
& $Python -m pip install --upgrade pip
& $Pip install -r (Join-Path $ComfyApp "requirements.txt")

# CPU torch from requirements.txt is not usable on GPU machines — reinstall CUDA build on Windows
if ($IsWindows -or $env:OS -match "Windows") {
    Write-Host "Installing CUDA-enabled PyTorch (cu124) ..."
    & $Pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu124 --force-reinstall
    & $Pip install "typing-extensions>=4.14.1"
}

# --- extra_model_paths.yaml ---
$ModelsPathNormalized = $ModelsPath -replace '\\', '/'
$ExtraPathsTemplate = Join-Path $StackRoot "config\extra_model_paths.yaml.example"
$ExtraPathsDest = Join-Path $ComfyApp "extra_model_paths.yaml"
if (Test-Path $ExtraPathsTemplate) {
    $yaml = Get-Content $ExtraPathsTemplate -Raw
    $yaml = $yaml -replace 'COMFY_MODELS_PATH_PLACEHOLDER', $ModelsPathNormalized
    Set-Content -Path $ExtraPathsDest -Value $yaml -NoNewline
    Write-Host "Wrote $ExtraPathsDest"
}

# --- Model folder scaffold ---
$modelSubdirs = @(
    "checkpoints", "diffusion_models", "loras", "vae", "clip",
    "clip_vision", "text_encoders", "controlnet", "upscale_models", "embeddings"
)
foreach ($sub in $modelSubdirs) {
    $dir = Join-Path $ModelsPath $sub
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}
Write-Host "Model directories ready under $ModelsPath"

# --- Custom nodes ---
$CustomNodesList = Join-Path $StackRoot "config\custom_nodes.txt"
$CustomNodesDir = Join-Path $ComfyApp "custom_nodes"
if (Test-Path $CustomNodesList) {
    Get-Content $CustomNodesList | ForEach-Object {
        $line = $_.Trim()
        if (-not $line -or $line.StartsWith("#")) { return }
        $name = ($line -split '/')[-1] -replace '\.git$', ''
        $dest = Join-Path $CustomNodesDir $name
        if (Test-Path $dest) {
            Write-Host "Custom node already installed: $name"
        } else {
            Write-Host "Cloning custom node: $line"
            git clone $line $dest
            $req = Join-Path $dest "requirements.txt"
            if (Test-Path $req) {
                & $Pip install -r $req
            }
        }
    }
}

Write-Host ""
Write-Host "Install complete."
Write-Host "  ComfyUI app:  $ComfyApp"
Write-Host "  Models:       $ModelsPath"
Write-Host "  Next:         .\scripts\run.ps1"
