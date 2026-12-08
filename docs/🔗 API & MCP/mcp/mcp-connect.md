---
title: Connect the MCP server
excerpt: >-
  Add the Purchasely MCP server to Claude, ChatGPT, Codex, Cursor, VS Code or
  another MCP client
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
      slug: mcp-authentication
      title: Authentication and permissions
---
# Before you start

* You have a Purchasely Console account.
* The MCP server is enabled on your Purchasely account. During the beta, contact your Purchasely Customer Success Manager or the Purchasely support team to enable it.
* Your Console account does not use mandatory SSO. See [Limits](/docs/mcp-limits#sign-in).

Every client uses the same server URL:

```text
https://mcp.purchasely.io/mcp
```

The first time your assistant calls the server, your browser opens the Purchasely sign-in page. Sign in, then choose the applications and the permissions. See [Authentication and permissions](/docs/mcp-authentication).

# Option 1: install the Purchasely AI Plugin

In Claude Code, Codex and GitHub Copilot CLI, the [Purchasely AI Plugin](/docs/purchasely-ai-plugin) installs the MCP server and the Purchasely SDK skills together. This is the recommended path if you also work on your app code.

<Tabs>
  <Tab title="Claude Code">

    ```text
    /plugin marketplace add Purchasely/Purchasely-AI-Plugin
    /plugin install purchasely@Purchasely-AI-Plugin
    ```

    Then run `/mcp`, select `purchasely` and sign in.

  </Tab>
  <Tab title="Codex">

    ```shell
    codex plugin marketplace add Purchasely/Purchasely-AI-Plugin
    ```

    Start Codex, run `/plugins`, search for `purchasely` and install it. In the Codex App, open **Plugins**, select the Purchasely marketplace and install `purchasely`.

  </Tab>
  <Tab title="GitHub Copilot CLI">

    ```shell
    copilot plugin marketplace add Purchasely/Purchasely-AI-Plugin
    copilot plugin install purchasely@Purchasely-AI-Plugin
    ```

  </Tab>
</Tabs>

In Cursor and Gemini CLI, the plugin installs the SDK skills only. Add the MCP server with option 2.

# Option 2: add the MCP server only

<Tabs>
  <Tab title="Claude.ai and Claude Desktop">

    1. Open **Customize > Connectors**.
    2. Select **Add custom connector**.
    3. Enter the name `Purchasely` and the URL `https://mcp.purchasely.io/mcp`.
    4. Select **Add**, then **Connect**, and sign in.

    On Claude Team and Enterprise plans, an Owner adds the connector for the organization first. Then each member selects **Connect** and signs in with their own Purchasely account.

  </Tab>
  <Tab title="Claude Code">

    ```shell
    claude mcp add --transport http purchasely https://mcp.purchasely.io/mcp
    ```

    Then start Claude Code, run `/mcp`, select `purchasely` and sign in.

  </Tab>
  <Tab title="ChatGPT">

    ChatGPT accepts custom MCP connectors on the web, on Business, Enterprise and Edu workspaces. A workspace admin can have to allow custom connectors first.

    Create a custom connector with the URL `https://mcp.purchasely.io/mcp` and OAuth authentication. ChatGPT then opens the Purchasely sign-in page.

  </Tab>
  <Tab title="Codex">

    ```shell
    codex mcp add purchasely --url https://mcp.purchasely.io/mcp
    ```

    If Codex does not open the sign-in page, run:

    ```shell
    codex mcp login purchasely
    ```

  </Tab>
  <Tab title="Cursor">

    Add the server to `~/.cursor/mcp.json` (all projects) or `.cursor/mcp.json` (one project):

    ```json
    {
      "mcpServers": {
        "purchasely": {
          "url": "https://mcp.purchasely.io/mcp"
        }
      }
    }
    ```

    Open **Cursor Settings > MCP** and select **Connect** next to `purchasely`.

  </Tab>
  <Tab title="VS Code">

    Add the server to `.vscode/mcp.json` in your workspace:

    ```json
    {
      "servers": {
        "purchasely": {
          "type": "http",
          "url": "https://mcp.purchasely.io/mcp"
        }
      }
    }
    ```

    Select **Start** above the server entry, then sign in. VS Code sends at most 128 tools per request. See [Limits](/docs/mcp-limits#limits-of-ai-clients).

  </Tab>
  <Tab title="Gemini CLI">

    ```shell
    gemini mcp add --transport http purchasely https://mcp.purchasely.io/mcp
    ```

    Then start Gemini CLI and run `/mcp auth purchasely`.

  </Tab>
  <Tab title="Other clients">

    Any MCP client that supports remote servers over Streamable HTTP and OAuth can connect:

    * **URL**: `https://mcp.purchasely.io/mcp`
    * **Transport**: Streamable HTTP
    * **Authentication**: OAuth 2.0 with dynamic client registration and PKCE. The client discovers the authorization server from the server's `401` response.

    Do not add an API key or an `Authorization` header to the configuration.

  </Tab>
</Tabs>

# Check the connection

Ask your assistant:

```text
List my Purchasely applications.
```

The assistant calls `list_apps` and shows the applications that you selected when you signed in.

# For administrators

* **Claude Team and Enterprise**: an Owner adds the custom connector before members can connect.
* **Claude Code with managed settings**: if your organization limits the MCP servers and plugins that Claude Code can use, allow the server URL `https://mcp.purchasely.io/*` and the plugin repository `Purchasely/Purchasely-AI-Plugin`.
* **ChatGPT Enterprise**: the workspace setting that lets members create connectors with MCP servers is off by default.
