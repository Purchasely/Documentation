---
title: MCP Server
excerpt: >-
  Connect Claude, ChatGPT, Codex, Cursor or any MCP client to your Purchasely
  account, then ask questions about your setup and your results in plain words
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
The Purchasely MCP server connects your AI assistant to your Purchasely account. Once connected, you ask questions in plain words, such as "Which placements drove the most sales last month?", and the assistant reads the answer from your account. It can also make changes for you, such as creating an audience, when you ask for them.

MCP, the Model Context Protocol, is the open standard that AI assistants use to reach external tools. The server address is:

```text
https://mcp.purchasely.io/mcp
```

<Callout icon="🤖" theme="info">
  The MCP server reaches your account. The [Purchasely AI Plugin](purchasely-ai-plugin) adds the know-how to integrate, review and debug the SDK in your code. The plugin includes the MCP server, so installing the plugin is the quickest way to get both.
</Callout>

***

## What it can do

| Area | Examples |
| --- | --- |
| Read your setup | applications, products and plans, placements, audiences, screens, Flows, campaigns, A/B tests, surveys, Web2App funnels |
| Read your results | MRR, subscription base and movements, new subscriptions and trials, conversion by screen, placement or A/B variant, active users, SDK versions, Flow paths |
| Explain a chart | how each dashboard chart is computed, what it counts and what it leaves out, so the assistant explains a figure instead of guessing |
| Look up customers | a user and their purchase history, a subscription and its events |
| Make changes | create or update audiences, campaigns, A/B tests, surveys and Web2App funnels. Generate or edit a screen or a Flow from a description |

What it does not do:

* It does not process payments and does not move money. It configures what your apps offer and reads the results.
* It does not create products in the App Store or Google Play. Create them in App Store Connect or the Google Play Console first.
* It only reaches the applications of your own Purchasely account, within the permissions you grant when you connect.

***

## Connect your account

The first time your assistant uses the server, it opens a Purchasely sign-in page in your browser.

1. **Sign in** with your Purchasely Console account.
2. **Choose the applications** the assistant can reach: all of them, or a list.
3. **Choose the permissions**: Full access, Read-only, or a custom set. On accounts with fine-tuned permissions, you can turn each permission on or off. The connection never gets more rights than your own Console account.
4. **Authorize.** The assistant can now call the server.

To disconnect, remove the Purchasely connector or server from your assistant. To change the applications or permissions, disconnect, then connect again.

<Callout icon="⚠️" theme="warn">
  Accounts that must sign in through SSO cannot connect yet. Use a Console account that signs in with a password.
</Callout>

***

## Install it

<Tabs>
  <Tab title="Claude Code">

    Install the plugin, which brings the MCP server with it:

    ```text
    /plugin marketplace add Purchasely/Purchasely-AI-Plugin
    /plugin install purchasely@Purchasely-AI-Plugin
    ```

    Or add the MCP server alone:

    ```shell
    claude mcp add --transport http purchasely https://mcp.purchasely.io/mcp
    ```

  </Tab>
  <Tab title="Claude (web and desktop)">

    1. Open **Customize**, then **Connectors**.
    2. Select **Add custom connector**.
    3. Name it `Purchasely` and paste `https://mcp.purchasely.io/mcp` as the URL.
    4. Select **Connect** and sign in.

    On Claude Team and Enterprise, an Owner adds the connector for the organization first. Members then connect their own account.

  </Tab>
  <Tab title="ChatGPT">

    Once Purchasely is listed in the ChatGPT plugin directory, search for **Purchasely**, install it, then sign in.

    On ChatGPT Enterprise, a workspace admin may have to allow plugins with MCP servers first.

  </Tab>
  <Tab title="Codex">

    ```shell
    codex plugin marketplace add Purchasely/Purchasely-AI-Plugin
    ```

    Then open `/plugins`, search for `purchasely`, and install the plugin. It brings the MCP server with it.

  </Tab>
  <Tab title="Cursor">

    Add the server to `~/.cursor/mcp.json`:

    ```json
    {
      "mcpServers": {
        "purchasely": {
          "url": "https://mcp.purchasely.io/mcp"
        }
      }
    }
    ```

  </Tab>
  <Tab title="Other clients">

    Any MCP client that supports remote servers and OAuth sign-in can connect. Add a remote server, or HTTP server, with this URL:

    ```text
    https://mcp.purchasely.io/mcp
    ```

  </Tab>
</Tabs>

***

## Try it

Once connected, ask your assistant:

* "Summarize how my MRR and conversions moved over the last 30 days."
* "Which placements and audiences drove the most sales last month?"
* "Create an audience of iOS users with no active subscription."

Before a tool changes something in your account, most assistants show the change and ask you to confirm it. Read the change before you accept it.

***

## For administrators

* **Claude Team and Enterprise.** An Owner adds the connector before members can connect. If your organization restricts Claude Code, allow the server `https://mcp.purchasely.io/*` and the plugin repository `Purchasely/Purchasely-AI-Plugin`.
* **ChatGPT Enterprise.** Plugins with MCP servers are turned off by default. A workspace admin turns them on in the workspace settings.
* **Permissions.** Each connection uses the permissions chosen at sign-in, within the rights of the Console account that signed in. Give an assistant a Read-only connection when it only needs to answer questions.

***

## Limits

* **Rate.** Each connection can make up to 60 calls per minute.
* **VS Code.** GitHub Copilot in VS Code accepts at most 128 tools per request, and the server offers more. Turn on Copilot's virtual tools setting, or use another client.
* **Codex.** Codex stops a tool call after 60 seconds by default. A dashboard over a long date range can take longer: shorten the range, or raise `tool_timeout_sec` in your Codex settings.

***

## Data and privacy

The assistant you connect sends your questions to the server and receives the answers. These answers then go to the AI provider you use, such as Anthropic or OpenAI, under your own agreement with that provider. Choose the applications and permissions of each connection with this in mind.

Read the [Purchasely Privacy Policy](https://www.purchasely.com/privacy-policy) for how Purchasely handles this access.

***

## Support

If a connection fails or an answer looks wrong, contact us through the [Purchasely support page](https://www.purchasely.com/support). Tell us which assistant you use, what you asked, and when.

***

## Documentation server

A separate MCP server lets your assistant search this documentation and the API reference. Add it alongside the Purchasely MCP server when your assistant writes code against the SDK or the API:

```text
https://docs.purchasely.com/mcp
```
