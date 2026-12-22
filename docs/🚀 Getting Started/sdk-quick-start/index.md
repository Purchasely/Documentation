---
title: Quick Start Guide for Subscription Apps
excerpt: >-
  In this section you will find the details to implement the Purchasely SDK into
  your app
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: Direct access to the different steps
  pages:
    - type: basic
      slug: sdk-installation
      title: SDK installation
    - type: basic
      slug: sdk-initialization
      title: SDK initialization
    - type: basic
      slug: running-modes
      title: Running modes
    - type: basic
      slug: sdk_deeplinks
      title: SDK Deeplinks
    - type: basic
      slug: screens-display
      title: Screens display
    - type: basic
      slug: processing-transactions
      title: Transactions processing
    - type: basic
      slug: entitlements-management
      title: Entitlements management
    - type: basic
      slug: testing
      title: Testing
---
<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#sdk"
  title="Inside the Purchasely SDK"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

<Callout icon="🤖" theme="okay">
  ### Integrate faster with the Purchasely CLI and your AI assistant

  Install the [Purchasely CLI](cli), then run `purchasely ai install` to add the Purchasely skills to Claude Code, Codex, Cursor or another AI coding assistant. The `purchasely-integrate` skill reads your app and follows the steps of this guide for your platform. It helps you install the SDK, start it, display paywalls and process transactions. With your Management API key, the CLI also gives the real placements, products and plans of your account to the assistant. The [CLI](cli) page gives a prompt that does all the setup for you.
</Callout>

# Technologies available for the SDK

The Purchasely SDK is developed natively on the following platforms:

- iOS - Swift (minimum version 13.4)
- Android - Kotlin (minimum version 23)

For hybrid apps, our <Glossary>bridge sdk</Glossary>s are available for:

- React Native
- Flutter
- Cordova

# Current version per platform

| Platform         | SDK Version |
| :--------------- | :---------- |
| **iOS**          | 6.4.0       |
| **Android**      | 6.4.0       |
| **Flutter**      | 6.3.0       |
| **React Native** | 6.3.0       |
| **Cordova**      | 6.3.0       |

# Implementation process

Follow these steps to implement the SDK into your app:

1. [Install the SDK](sdk-installation) by importing it into your app project
2. [Choose your running mode](running-modes) that suits your needs
3. [Initialize the SDK](sdk-initialization) when the app starts
4. [Manage deeplinks](deeplinks-management) to enable no-code automations
5. [Display your first In-App Experience](in-app-experience-display)
6. [Process transaction](processing-transactions) when a user makes a purchase
7. [Manage entitlements](entitlements-management) to enable users to access the premium benefits of their purchases
8. [Listeners / delegates for UI / SDK Events and Custom User Attributes](listener-delegate) to gain real-time insights on user's interactions with Purchasely Screens and personalize the user experience (optional but recommended)

<br />

The overall process takes a mobile developer between a few hours to a day of work for a straightforward implementation. This time can vary depending on the complexity of your app code and the advanced features of the Purchasely SDK you want to implement.

# Testing

Once you've finished implementing Purchasely into your app, follow our [checking list](sdk-integration-checking) to test your implementation.
