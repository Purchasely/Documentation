---
title: MCP troubleshooting
excerpt: Fix the common problems of the Purchasely MCP server connection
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
      slug: mcp-security-and-privacy
      title: MCP security and privacy
---
| Problem | Cause | Solution |
| :-- | :-- | :-- |
| After the sign-in, the page shows "The Management API is not yet generally available." | The MCP server is not enabled on your Purchasely account. | Contact your Purchasely Customer Success Manager or the Purchasely support team. |
| The sign-in page shows "Your organization uses SSO". | Your account uses mandatory SSO. The MCP sign-in does not support SSO yet. | Contact the Purchasely support team. |
| The sign-in page asks for a 2FA code. | Your account uses two-factor authentication. | Enter the code from your authenticator app with your password. |
| The browser goes back to the sign-in page again and again. | The browser does not keep the Purchasely session cookie, or the client started a new connection. | Allow cookies for `mcp.purchasely.io`, close the other sign-in tabs and connect again from your AI client. |
| The consent page shows "You don't have any permissions that can be granted to an MCP token." | Your Console role has no permission that the MCP server can use. | Ask an administrator of your Purchasely account to change your role. |
| The client shows `401 Unauthorized` or asks you to authenticate again. | The token expired: the renewal stops after 30 days without use, or your account access changed. | Reconnect: run `/mcp` in Claude Code, `codex mcp login purchasely` in Codex, or select **Connect** in the client. |
| The client cannot connect, or shows `404`. | The URL is wrong. | Use exactly `https://mcp.purchasely.io/mcp`. |
| The assistant does not show an application. | You selected specific applications at the consent, or your Console account has no access to this application. | Disconnect and connect again, then select the application or **All applications I can access**. |
| A tool is missing, or the assistant answers "Tool not found". | The tool needs a permission that the connection does not have, or a feature that your account does not have. | Connect again with a larger role. See the **Note** column of the [tool reference](/docs/mcp-tools) for the features. |
| VS Code shows "Cannot have more than 128 tools per request". | VS Code limits the number of tools. | Disable the tools that you do not need in the tool picker. See [Limits](/docs/mcp-limits#limits-of-ai-clients). |
| A tool answers `RATE_LIMITED`. | The connection made too many calls in one minute. | Wait the number of seconds in `retry_after`. See [Rate limits](/docs/mcp-limits#rate-limits). |
| An analytics tool answers `QUERY_TIMEOUT`, or Codex stops the call. | The query took more than 60 seconds. | Ask for a shorter period or fewer breakdowns. In Codex, increase `tool_timeout_sec`. |
| A write tool answers that a permission is missing. | The connection is read-only, or its role does not include this action. | Connect again with a role that includes the action. |

# Get help

Contact the Purchasely support team at [purchasely.com/support](https://www.purchasely.com/support). Give the name of your AI client, the time of the problem and the error message.
