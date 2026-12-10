---
title: MCP server
excerpt: >-
  Connect Claude, ChatGPT, Codex, Cursor or another AI assistant to your
  Purchasely account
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
      slug: mcp-connect
      title: Connect the MCP server
    - type: basic
      slug: mcp-example-prompts
      title: MCP example prompts
---
<Callout icon="🚧" theme="warn">
  ### Beta

  The Purchasely MCP server is in beta. Purchasely enables it account by account. To get access, contact your Purchasely Customer Success Manager or the Purchasely support team.
</Callout>

The Purchasely MCP server connects your AI assistant to your Purchasely account. You ask in your own words. The assistant reads your configuration and your analytics, and it makes changes when you ask for them.

MCP (Model Context Protocol) is the open standard that AI assistants use to call external tools. Claude, ChatGPT, Codex, Cursor, VS Code and many other clients support it.

**Server URL:**

```text
https://mcp.purchasely.io/mcp
```

You do not need an API key. You sign in with your Purchasely Console account, and you choose the applications and the permissions of the connection.

# What you can do

* **Read your configuration**: applications, products and plans, placements, audiences, screens, flows, campaigns, A/B tests, surveys and custom events.
* **Read your analytics**: MRR, active subscriptions, activations, reactivations, paid subscription movements and retention, paywall conversion, A/B test results and survey results.
* **Look up users**: find a user by ID, and read their subscriptions, one-time purchases and webhook deliveries.
* **Make changes when you ask for them**: create or update placements, audiences, campaigns, products and plans, custom events and user attributes, and Apple retention messages.
* **Create screens and flows with AI**: generate a screen from a brief or from screenshots, edit a screen with an instruction, or generate a multi-step flow. This needs a feature that Purchasely enables per account.

The [tool reference](/docs/mcp-tools) lists every tool.

# Who it is for

Product, growth, marketing and engineering teams that use Purchasely. You need a Purchasely Console account. The assistant can do only what your own Console account can do.

# What it never does

* It does not process payments and does not move money. It configures what your apps offer and reads the results.
* It does not reach the data of other Purchasely accounts. It reaches only the applications of your own account, and only the applications that you select when you connect.
* It does not give the assistant more rights than you have. The permissions of a connection are always a part of the permissions of your Console account.

# MCP server, AI Plugin or CLI

Purchasely gives AI assistants three tools. They work together.

| Tool | What it gives your assistant | Use it to |
| :-- | :-- | :-- |
| MCP server (this page) | Access to your Purchasely account | Read and change your configuration and read your analytics, from a chat or an agent |
| [CLI](/docs/cli) | The Purchasely SDK skills (`purchasely ai install`), and the Management API in a terminal, with an API key | Integrate, review, debug and migrate the SDK in your app code, and script your account from a terminal or a CI job |
| [Purchasely AI Plugin](/docs/purchasely-ai-plugin) | The same SDK skills, installed by hand, and the MCP server in Claude Code, Codex and GitHub Copilot CLI | Install the skills without the CLI |

# Get started

1. [Connect the MCP server](/docs/mcp-connect) to your AI assistant.
2. Sign in and choose the permissions. See [Authentication and permissions](/docs/mcp-authentication).
3. Try the [example prompts](/docs/mcp-example-prompts).

If something does not work, read [Troubleshooting](/docs/mcp-troubleshooting) and [Limits](/docs/mcp-limits).

# Documentation server

A separate MCP server lets your assistant search this documentation and the API reference. It does not reach your account. Add it next to the Purchasely MCP server when your assistant writes code against the SDK or the API:

```text
https://docs.purchasely.com/mcp
```

<Callout icon="ℹ️" theme="info">
  An earlier version of this page described only the documentation server. To work with your Purchasely account, use `https://mcp.purchasely.io/mcp`.
</Callout>
