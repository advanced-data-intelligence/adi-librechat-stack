# LibreChat Configuration

The ADI overlay lives in:

```text
overlays/librechat.yaml
```

It adds a custom endpoint named:

```text
ADI Local
```

The endpoint targets Ollama's OpenAI-compatible API:

```text
http://host.docker.internal:11434/v1/
```

That hostname is for Docker containers reaching an Ollama service running on the host.

If Ollama runs inside another container or on another machine, change `baseURL` in `overlays/librechat.yaml`.

