# MCP Servers

LibreChat can be part of an ADI workstation where local models use tools through MCP servers.

This repo includes a starter example:

```text
mcp/example-mcp-servers.json
```

Use it as a reference, then wire your real servers into the LibreChat MCP configuration supported by your installed LibreChat version.

Good starter MCP tools:

- filesystem access for a scoped workspace
- shell/command tools with strong allowlists
- browser or web fetch tools
- local knowledge/document search
- calendar/tasks/reminders if you trust the environment

Keep MCP permissions narrow. Local models are powerful because they can act, but that also means tool boundaries matter.

