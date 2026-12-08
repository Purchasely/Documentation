---
title: MCP example prompts
excerpt: Requests to try with the Purchasely MCP server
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
      slug: mcp-tools
      title: MCP tool reference
---
Write your request in your own words. You do not need to know the tool names. Name the application when your account has more than one, or the assistant asks you which one to use.

# Analytics

| Goal | Try asking |
| :-- | :-- |
| Follow your revenue | `Summarize how my MRR and conversions moved over the last 30 days.` |
| Get one number | `What was my MRR last month?` |
| Find what sells | `Which placements and audiences drove the most sales last month?` |
| Follow the subscription base | `How many subscriptions started and how many paying subscriptions churned each week this quarter?` |
| Understand a chart | `Explain how the paywall conversion chart is calculated.` |

# Configuration

| Goal | Try asking |
| :-- | :-- |
| Review the setup | `List the placements of my iOS app and the screen that each one shows by default.` |
| Create an audience | `Create an audience of iOS users with no active subscription.` |
| Change the targeting | `On the onboarding placement, show the screen "Spring offer" to the audience "Lapsed users".` |
| Check the catalog | `List my products and plans, with their App Store and Google Play product IDs.` |
| Find integration problems | `List the integration errors of my Android app and explain how to fix them.` |

# Screens and flows

These requests need the AI screen creation feature on your account. See the [tool reference](/docs/mcp-tools).

| Goal | Try asking |
| :-- | :-- |
| Generate a screen | `Generate a paywall for my yearly plan with a 7-day free trial, in the style of my app.` |
| Copy a design | `Create a screen from these screenshots.` (attach the screenshots) |
| Edit a screen | `On the screen "Black Friday", make the call-to-action button green and shorten the title.` |
| Generate a flow | `Generate a three-step onboarding flow that ends with my main paywall.` |

A generation takes a few minutes. The assistant starts it, then checks its progress.

# Users and subscriptions

| Goal | Try asking |
| :-- | :-- |
| Look up a user | `Find the user with ID 12345 and show their subscriptions.` |
| Check webhooks | `Were the webhooks of this subscription delivered?` |

# Tips

* **Ask for a read first.** For example: `Show me the placement before you change it.` Then ask for the change.
* **Confirm the changes.** Most AI assistants ask you to approve a tool that changes or deletes data. Read the request before you approve it.
* **Give the period.** For analytics, give a period and a time zone if they matter to you.
* **Use read-only permissions to explore.** A read-only connection cannot change anything. See [Authentication and permissions](/docs/mcp-authentication).
