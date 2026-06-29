# Quickstart

## Requirements

- Git
- Docker Desktop or Docker Engine with Compose
- Ollama running on the host
- Enough RAM/VRAM for the model you choose

## 1. Bootstrap LibreChat

```bash
./scripts/bootstrap-librechat.sh
```

Windows:

```powershell
.\scripts\bootstrap-librechat.ps1
```

## 2. Pull ADI Models

```bash
./scripts/pull-adi-models.sh
```

Windows:

```powershell
.\scripts\pull-adi-models.ps1
```

## 3. Start LibreChat

```bash
cd LibreChat
docker compose -f docker-compose.yml -f ../overlays/docker-compose.override.yml up -d
```

Open:

```text
http://localhost:3080
```

Choose the **ADI Local** endpoint in LibreChat.

