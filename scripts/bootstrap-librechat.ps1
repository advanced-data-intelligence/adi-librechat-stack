$ErrorActionPreference = "Stop"

if (-not (Test-Path ".\LibreChat")) {
  git clone https://github.com/danny-avila/LibreChat.git LibreChat
}

Push-Location .\LibreChat
try {
  if (-not (Test-Path ".\.env")) {
    Copy-Item .\.env.example .\.env
    Write-Host "Created LibreChat\.env from upstream .env.example"
  }
}
finally {
  Pop-Location
}

Write-Host ""
Write-Host "LibreChat is ready."
Write-Host "Next:"
Write-Host "  cd .\LibreChat"
Write-Host "  docker compose -f docker-compose.yml -f ..\overlays\docker-compose.override.yml up -d"

