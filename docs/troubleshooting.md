# Troubleshooting

## LibreChat cannot reach Ollama

Check Ollama is running:

```bash
ollama list
```

Check the OpenAI-compatible endpoint:

```bash
curl http://localhost:11434/v1/models
```

If LibreChat runs in Docker, it usually needs:

```text
http://host.docker.internal:11434/v1/
```

## Model does not show up

Pull it first:

```bash
ollama pull hf.co/AdvancedDataIntelligence/adi-qwen3.5-4b-glm5.2-general-GGUF:Q4_K_M
```

Then restart LibreChat:

```bash
docker compose restart api
```

## Old llama.cpp / GGUF runtime issues

Use current Ollama or current llama.cpp-based runtimes. Some newer model architectures and metadata need recent loaders.

