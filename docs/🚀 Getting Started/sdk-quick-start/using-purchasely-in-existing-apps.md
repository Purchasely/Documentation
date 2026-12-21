---
title: Using Purchasely with an existing payment system
excerpt: >-
  This section describes how to implement Purchasely with your existing
  Subscription Infrastructure
deprecated: false
hidden: false
metadata:
  title: ''
  description: >-
    Purchasely offers 3 modules that can be used independently, including
    transaction infrastructure, subscription data hub, and a no-code
    experimentation lab. The "observer" mode allows you to leverage the features
    of Purchasely without migrating your existing subscription infrastructure.
  robots: index
next:
  description: ''
  pages:
    - type: basic
      slug: observer-mode
      title: How the observer mode works?
---
Already have a subscription system in your app? You don't need to replace it to use Purchasely.

Purchasely is modular. With **observer mode**, you keep your current payment system, whether it's in-house, StoreKit or Google Play Billing used directly, or a third-party provider, and use Purchasely to build, launch and test every conversion moment on top of it.

## What you can use with your existing payment system

| Module                          | What it does                                                                                                                                                                                                                              |
| ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Purchasely Core**             | Build native screens without code and launch them instantly to the right users: AI-powered screen builder, placements and campaigns, audience targeting, multiple display modes, AI-powered localization, publishing without app updates. |
| **Purchasely Paywall**          | Turn more users into subscribers: UI, price and SKU A/B testing, dynamic offers by audience, advanced experiment analytics, and conversion, revenue and subscription dashboards with MCP access.                                          |
| **Purchasely In-App Flows**     | Build personalized native journeys, such as onboarding, activation or upsell, with an AI-powered flow builder, conditional branching, journey A/B testing and flow dashboards.                                                            |
| **Purchasely Retention**        | Reach churners at the right moment, with App Store promotional offers and retention messages, Google Play developer-determined offers, and win-back dashboards.                                                                           |
| **Extended Targeting** (add-on) | Bring your own data: trigger campaigns from custom events, sync audiences from your CRM or CDP, send server-side user attributes, and measure against your own success KPIs.                                                              |

## How observer mode works

Your payment system keeps processing transactions. Purchasely displays the screens and observes the purchases to fill its dashboards. Integration only involves your mobile developers:

1. Purchasely displays the screen.
2. When the user taps a purchase button, the **Action Interceptor** passes the selected plan to your app.
3. Your app processes the transaction with your existing system and confirms the result.
4. Purchasely synchronizes automatically and closes the screen.

<Callout icon="📘" theme="info">
  ### In observer mode, Purchasely doesn't finish App Store transactions or acknowledge Google Play transactions. Your system stays in charge of them.

  See the [observer mode guide](https://docs.purchasely.com/docs/observer-mode) for setup.
</Callout>

## Move your transactions to Purchasely when you're ready

**Purchasely Transaction** handles iOS and Android transactions, real-time subscriber status, automatic access to subscribed content and services, and app-to-web payments through Stripe.

You don't need it to get started. Start with observer mode, and switch your transaction processing to Purchasely when it fits your roadmap. You won't pay for two transaction providers in the meantime. Our team helps you migrate when the time comes.

Purchasely will handle everything and handover to you when a transaction needs to be processed.<br />Every necessary information including store product id and promotional offer informations will be provided.

> 🚧 Migrate when you want and save time and money
>
> - Don't want to handle another migration of your infrastructure to support new Google Billing API?
> - Not ready to migrate to StoreKit 2
> - Don't want to pay twice for RevenueCat and Purchasely?
>
> Whatever the reason we will help you to swiftly migrate your transaction engine whenever this is relevant to you.
