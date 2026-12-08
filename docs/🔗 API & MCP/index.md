---
title: API
excerpt: >-
  Reference documentation for the Purchasely Management API and Client API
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
      slug: management-api
      title: Management API
    - type: basic
      slug: cli
      title: CLI
    - type: basic
      slug: custom-audiences-api
      title: Custom Audiences API
    - type: basic
      slug: custom-user-attributes-api
      title: Custom User Attributes API
---

Purchasely offers two APIs to interact with your Purchasely data programmatically:

* The **Management API** operates your account: your applications and catalog, your screens, your targeting (placements, audiences, campaigns), your A/B tests, customer data, and your analytics. See the [Management API](/docs/management-api) guide to create a key and send your first request, and the [API Reference](https://docs.purchasely.com/reference) for every endpoint. To use the Management API from a terminal, a CI job or an AI coding agent, see the [CLI](/docs/cli) (beta).
* The **Client API** syncs data from your CRM, CDP, or backend systems, such as the audiences you build there. It is described below.

To work with your account from an AI assistant (Claude, ChatGPT, Codex, Cursor), connect the [MCP server](/docs/mcp) (beta). You sign in with your Console account: you do not need an API key.

# Client API

The Purchasely Client API allows you to interact with your Purchasely data programmatically. Use it to sync data from your CRM, CDP, or backend systems.

## Authentication

All Client API requests require a **Bearer token**. Create and manage API keys from **Settings > Client API Keys** in the Purchasely Console.

```
Authorization: Bearer YOUR_API_KEY
```

## Base URL

```
https://api.purchasely.io/client/mobile_applications/{app_id}
```

## Available APIs

* [Custom Audiences API](custom-audiences-api) — Create and sync user custom audiences from external tools
* [Custom User Attributes API](custom-user-attributes-api) — Set user attributes from your server, your CRM or your CDP, and use them in your Audiences
