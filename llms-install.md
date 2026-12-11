# i18n Missing Keys & Locale Sync · GlotGrid — One-Click MCP Installation Guide (`llms-install.md`)

GlotGrid (`glotgrid-mcp`) is a 100% local Node.js (>= 24) MCP server and i18n release-gate engine. It loads 7 localization formats (nested/flat JSON, YAML, VS Code `package.nls*.json`, DeepSeek Harness `locale/*.json`, Flutter `.arb`, Apple `.xcstrings`, and Android `strings.xml`), scans `.tsx`/`.jsx`/`.vue`/`.html`/`.ts` UI source for hardcoded strings, runs 6 deterministic release checks (`0–100` score), prepares `<1,500`-token glossary-locked translation batches, and validates round-trip writeback with zero cloud LLM cost.

## MCP Configuration (`cline_mcp_settings.json` / `mcp.json`)

```json
{
  "mcpServers": {
    "glotgrid": {
      "command": "npx",
      "args": ["-y", "glotgrid-mcp@latest", "mcp"],
      "disabled": false,
      "autoApprove": [
        "glotgrid_audit",
        "glotgrid_scan_hardcoded",
        "glotgrid_prepare_batch",
        "glotgrid_open"
      ]
    }
  }
}
```

## Verification

1. Ensure Node.js 24+ (`node -v`) and `npx` are available on `PATH`.
2. Over `stdio`, GlotGrid exposes 5 tools: `glotgrid_audit`, `glotgrid_scan_hardcoded`, `glotgrid_prepare_batch`, `glotgrid_apply_translations`, and `glotgrid_open`.
