$ErrorActionPreference = "Stop"

$model = if ($env:OLLAMA_MODEL) { $env:OLLAMA_MODEL } else { "qwen3:8b" }
$aliasName = if ($env:OLLAMA_ALIAS) { $env:OLLAMA_ALIAS } else { "my-ai" }

if (-not (Get-Command ollama -ErrorAction SilentlyContinue)) {
    Write-Error "Ollama is not installed. Install it from https://ollama.com/download, reopen PowerShell, and rerun this script."
}

Write-Host "Pulling model: $model"
ollama pull $model
if ($LASTEXITCODE -ne 0) { throw "ollama pull failed" }

$tempModelfile = Join-Path $env:TEMP "my-ai-Modelfile"
"FROM $model" | Set-Content -Path $tempModelfile -Encoding utf8

Write-Host "Creating local Ollama alias: $aliasName"
ollama create $aliasName -f $tempModelfile
if ($LASTEXITCODE -ne 0) { throw "ollama create failed" }

Remove-Item $tempModelfile -ErrorAction SilentlyContinue
Write-Host ""
Write-Host "Setup complete. Start chatting with:"
Write-Host "  ollama run $aliasName"
Write-Host ""
Write-Host "To choose a larger model, set the OLLAMA_MODEL environment variable to qwen3:14b before rerunning."
