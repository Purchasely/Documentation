---
title: MCP authentication and permissions
excerpt: >-
  Sign in with your Console account, choose the applications and the
  permissions, and disconnect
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
      slug: mcp-example-prompts
      title: MCP example prompts
---
The Purchasely MCP server uses OAuth. Your AI assistant never sees your password, and you do not put an API key in its configuration.

# Sign in

The first time your assistant calls the server, it opens the Purchasely sign-in page in your browser.

1. Enter the email and the password of your Purchasely Console account.
2. If your account uses two-factor authentication, enter your 2FA code too.
3. The consent page opens. It shows the name of the AI client that asks for access.

Accounts with mandatory SSO cannot sign in to the MCP server yet. See [Limits](/docs/mcp-limits#sign-in).

# Choose the applications

Select the applications that the assistant can reach:

* **All applications I can access (now and in the future)**: the connection follows your Console access, including the applications added later.
* **Specific applications**: the connection reaches only the applications that you select.

The assistant never reaches the applications of another Purchasely account.

# Choose the permissions

You choose a role for the connection. The role sets the tools that the assistant sees and can call. The consent page shows the permissions of each role before you authorize.

| Role | What the assistant can do |
| :-- | :-- |
| Read-only | Read your configuration, your analytics and your users. It changes nothing. |
| Support | The permissions of the Support role in the Console |
| Developer | The permissions of the Developer role in the Console |
| Editor | The permissions of the Editor role in the Console |
| Full admin | Everything that your Console account can do through the MCP server |

The consent page shows only the roles that your own Console account can grant. The connection never gets account administration rights, such as the management of team members.

**Custom permissions** are an Enterprise feature. On Enterprise accounts, the consent page offers **Full access**, **Read-only** and **Custom**. With **Custom**, you select each permission by object (for example screens or audiences) and by action (view, create, edit, delete).

<Callout icon="💡" theme="info">
  Start with **Read-only**. Connect again with a larger role when you want the assistant to make changes.
</Callout>

# Sessions and tokens

* An access token is valid for 12 hours. Your AI client renews it without a new sign-in.
* The renewal stops after 30 days without use. You then sign in again.
* If your Console account is removed from your Purchasely account, its MCP connections stop working.
* The permissions of a connection do not change after the consent. To change them, disconnect and connect again.

# Disconnect

To disconnect an AI client, remove the Purchasely connector or server in that client:

* **Claude.ai and Claude Desktop**: **Customize > Connectors**, then disconnect or remove Purchasely.
* **Claude Code**: `claude mcp remove purchasely`, or uninstall the plugin.
* **Codex**: `codex mcp logout purchasely` or `codex mcp remove purchasely`.
* **Cursor and VS Code**: remove the `purchasely` entry from `mcp.json`.

To make Purchasely revoke the tokens of a connection on the server, contact the Purchasely support team.
