---
title: MCP security and privacy
excerpt: How the Purchasely MCP server protects your account and your data
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
# Access control

* **OAuth, no API key.** You sign in on a Purchasely page. Your AI client gets a token, never your password. The token is valid for 12 hours and is renewed for 30 days at most without use.
* **Your rights, or less.** A connection can do only what your Console account can do, inside the role that you choose at the consent. It never gets the account administration rights.
* **Your applications only.** A connection reaches only the applications of your Purchasely account that you select at the consent.
* **Changes are marked.** Each tool tells the AI client if it only reads, if it creates data, or if it changes or deletes existing data. Most clients ask you to approve the tools that change or delete data.
* **Changes are recorded.** Purchasely records each change made through the MCP server with the Console account that made it, as for a change made in the Console.

# What the MCP server does not do

* It does not process payments and does not move money.
* It does not ask for store credentials. The tools that save App Store or Google Play keys are not available to AI assistants: enter these keys in the Console.

# Your data and your AI provider

The MCP server sends the result of each tool call to your AI client. Your AI provider (for example Anthropic, OpenAI or Cursor) then processes this data under its own terms and its own data settings. Some tools return data about your end users, such as user IDs and subscription history.

* Use read-only permissions and select only the applications that the assistant needs.
* Check the data settings of your AI provider, for example the use of your conversations for model training.

# Policies

* [Purchasely privacy policy](https://www.purchasely.com/privacy-policy)
* [Purchasely terms of service](https://www.purchasely.com/terms-of-service)
* [Purchasely support](https://www.purchasely.com/support)

To report a security problem, contact the Purchasely support team.
