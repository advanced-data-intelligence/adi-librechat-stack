# ADI LibreChat Stack

Run **Advanced Data Intelligence** models locally with **Ollama**, **LibreChat**, and MCP-ready configuration.

<p align="center">
  <a href="https://advanced-data-intelligence.github.io/adi-models-lab/">
    <img src="https://serve.thelabsource.com/u/FhQgYP.gif" width="860" alt="Advanced Data Intelligence local models">
  </a>
</p>

## What This Is

This repo is a practical overlay for the official LibreChat Docker stack. It gives you:

- ADI model pull scripts for Ollama
- A LibreChat `librechat.yaml` custom endpoint for local Ollama
- Docker Compose override files that mount ADI config into LibreChat
- MCP starter docs and example server config
- A model guide for choosing the right ADI model

```text
ADI GGUF models -> Ollama -> LibreChat -> MCP servers -> local AI workstation
```

## Quickstart

Clone this repo:

```bash
git clone https://github.com/advanced-data-intelligence/adi-librechat-stack.git
cd adi-librechat-stack
```

Bootstrap upstream LibreChat:

```bash
./scripts/bootstrap-librechat.sh
```

Pull ADI models into Ollama:

```bash
./scripts/pull-adi-models.sh
```

Start LibreChat:

```bash
cd LibreChat
docker compose -f docker-compose.yml -f ../overlays/docker-compose.override.yml up -d
```

Open:

```text
http://localhost:3080
```

For Windows PowerShell, use:

```powershell
.\scripts\bootstrap-librechat.ps1
.\scripts\pull-adi-models.ps1
cd .\LibreChat
docker compose -f docker-compose.yml -f ..\overlays\docker-compose.override.yml up -d
```

## ADI Models

| Model | Best For | Pull |
|---|---|---|
| `adi-qwen3.5-4b-glm5.2-general` | Fast local assistant | `ollama pull hf.co/AdvancedDataIntelligence/adi-qwen3.5-4b-glm5.2-general-GGUF:Q4_K_M` |
| `adi-qwen3.5-9b-glm5.2-general` | Larger local general assistant | `ollama pull hf.co/AdvancedDataIntelligence/adi-qwen3.5-9b-glm5.2-general-GGUF` |
| `adi-qwen3-8b-glm5.2-general` | General reasoning with more headroom | `ollama pull hf.co/AdvancedDataIntelligence/adi-qwen3-8b-glm5.2-general-GGUF:Q4_K_M` |
| `adi-qwen2.5-coder-7b-kimi2.7-code` | Local coding assistant | `ollama pull hf.co/AdvancedDataIntelligence/adi-qwen2.5-coder-7b-kimi2.7-code-GGUF:Q4_K_M` |

## Docs

- [Quickstart](docs/quickstart.md)
- [LibreChat configuration](docs/librechat-config.md)
- [MCP servers](docs/mcp-servers.md)
- [Hardware guide](docs/hardware-guide.md)
- [Troubleshooting](docs/troubleshooting.md)

## Links

- [ADI Models Lab](https://advanced-data-intelligence.github.io/adi-models-lab/)
- [Hugging Face: AdvancedDataIntelligence](https://huggingface.co/AdvancedDataIntelligence)
- [theLAB ADI models project](https://thelabsource.com/projects/adi-models.php)
- [LibreChat](https://www.librechat.ai/)

