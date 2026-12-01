# Toolcrew MCP server

Real prices for AI receptionists and AI voice agent platforms, inside your AI assistant.

[Toolcrew](https://toolcrew.app) reads the pricing page of 41 vendors every day and works out the full monthly bill at a given call volume, including the charges an advertised price leaves out. This MCP server gives that data to any assistant that supports the Model Context Protocol.

- **Address:** `https://mcp.toolcrew.app/mcp`
- **Transport:** Streamable HTTP
- **Sign-in:** none
- **Cost:** free
- **Access:** read-only
- **Documentation:** https://toolcrew.app/mcp

## Add it

**Claude (web, desktop, mobile):** Settings, Connectors, Add custom connector, then paste the address.

**Claude Code:**

```bash
claude mcp add --transport http toolcrew https://mcp.toolcrew.app/mcp
```

**Cursor:** add this to `.cursor/mcp.json` in your project, or `~/.cursor/mcp.json` for every project:

```json
{
  "mcpServers": {
    "toolcrew": {
      "url": "https://mcp.toolcrew.app/mcp"
    }
  }
}
```

**VS Code:** add this to `~/.copilot/mcp-config.json`, or `.mcp.json` in your workspace:

```json
{
  "mcpServers": {
    "toolcrew": {
      "type": "http",
      "url": "https://mcp.toolcrew.app/mcp"
    }
  }
}
```

**Other clients:** use the address above. Streamable HTTP, no sign-in.

## What you can ask

- "What would an AI receptionist cost my dental practice at 450 calls a month?"
- "Compare Rosie and Goodcall at 300 calls of 3 minutes."
- "Which AI receptionists cost under $200 a month at 500 calls?"
- "What does Vapi cost per minute once the AI and the phone line are added?"
- "Which plan does Smith.ai need for 1,000 calls, and what is the bill?"

## Tools

| Tool | What it returns | Inputs |
|---|---|---|
| `list_vendors` | Every vendor with starting price, billing model, languages and the date last checked | none |
| `get_vendor` | One vendor's pricing facts | `id` |
| `compare_vendors` | Two vendors side by side with the monthly bill at a volume | `a`, `b`; optional `calls` or `minutes`, `avg_minutes` |
| `estimate_cost` | Vendors ranked by monthly bill at a volume, lowest first | either `calls` or `minutes`; optional `avg_minutes`; optional `type` (`ai_receptionist`, `platform_for_developers`, `answering_service`); optional `limit` (default 10, maximum 50) |

A volume is `calls` or `minutes` a month, not both. Without a volume, `compare_vendors` uses 300 calls of 3 minutes.

`estimate_cost` and `compare_vendors` take an optional `require_hipaa` (true or false); each bill then says whether a BAA is included, needs a higher plan, adds a HIPAA add-on as its own line, is only on an unpriced plan, or is not confirmed. `get_vendor` returns a `hipaa` object with what the vendor's own pages state (`states_hipaa`, `signs_baa`, `baa_min_plan`, `baa_cost`, `evidence_url`, `last_checked`).

All four are read-only.

## The data

- Read daily from each vendor's own pricing page. Nothing is taken from third parties.
- US plans, in US dollars.
- The monthly bill uses the same calculator as toolcrew.app. Where a part of the bill is an estimate, the response says so.
- Vendors that publish no price are returned without a figure.
- Responses contain no affiliate or referral links.

How prices are checked: https://toolcrew.app/methodology

## Citing

Please credit "Data: toolcrew.app" and link the Toolcrew page included in each response.

## A wrong price?

Tell us: https://toolcrew.app/for-vendors?topic=pricing#form

## Licence

This documentation is MIT licensed. The data is free to use with attribution.
