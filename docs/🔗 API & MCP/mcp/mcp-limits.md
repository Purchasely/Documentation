---
title: MCP limits
excerpt: Rate limits of the Purchasely MCP server and limits of the AI clients
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
  pages:
    - type: basic
      slug: mcp-troubleshooting
      title: MCP troubleshooting
---
# Rate limits

The limits apply to each connection (each OAuth token), per minute.

| Calls | Limit |
| :-- | :-- |
| Tool calls | 60 per minute |
| Session requests (connection, tool list, ping) | 300 per minute |
| Slow analytics and catalog tools | 20 or 30 per minute, inside the 60 tool calls |

When a call goes above a limit, the server answers a `RATE_LIMITED` error with the number of seconds to wait (`retry_after`). Most AI assistants wait and try again.

# Screen and flow generation

* Each application can start 50 AI screen generations per day.
* A screen generation takes 2 to 4 minutes, a flow generation 2 to 5 minutes, and a screen edit about 10 seconds. The tool answers at once with an ID. The assistant then reads the progress.
* A generated screen is saved like a new screen in the Console. It is not attached to a placement or a campaign. If your application has no default screen, it becomes the default screen.
* When the request comes from Claude, the generated screen uses placeholder pictures instead of AI-generated pictures. Replace them in the Console or with a screen edit.

# Analytics

* A dashboard query stops after 60 seconds. The tool then answers a `QUERY_TIMEOUT` error. Ask for a shorter period or fewer breakdowns.
* Some live metrics of the Console dashboards are not available through the MCP server.

# Sign-in

* Accounts with mandatory SSO cannot sign in to the MCP server yet. The sign-in page shows "Your organization uses SSO". Contact the Purchasely support team.
* During the beta, Purchasely enables the MCP server account by account.

# Limits of AI clients

| Client | Limit | What to do |
| :-- | :-- | :-- |
| VS Code (GitHub Copilot) | VS Code sends at most 128 tools per request ("Cannot have more than 128 tools per request"). The Purchasely server can offer more. | Disable the tools that you do not need in the tool picker, or connect with read-only permissions. |
| Codex | Codex stops a tool call after 60 seconds by default (`tool_timeout_sec`). A slow analytics tool can stop before it answers. | Set a larger `tool_timeout_sec` for `purchasely` in `~/.codex/config.toml`. |
| ChatGPT | ChatGPT asks for a confirmation before each tool that is not marked as read-only. | Approve the write requests that you expect. |
| Claude Code | Claude Code loads the tool definitions on demand. | No action. The assistant searches the Purchasely tools when it needs them. |
| Claude.ai on Team and Enterprise plans | An Owner adds the connector before members can connect. | Ask an Owner of your Claude organization. |
