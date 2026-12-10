---
title: Screen Issue Report Template
excerpt: >-
  Template for reporting issues related to the Screen Composer or the way it’s
  displayed in your application.
deprecated: false
hidden: false
metadata:
  title: Screen Issue Report Template
  description: >-
    When reporting a screen-related issue, provide detailed information
    including screen reference, observed and expected behavior, steps to
    reproduce, visual evidence, display configuration, environment details, and
    any additional context to help the team resolve the issue efficiently.
  robots: index
---
<Callout icon="🤖" theme="okay">
  ### Before you contact Support

  Run the `purchasely-debug` skill in your AI coding assistant, in your codebase. The [Purchasely CLI](cli) installs this skill. It finds the cause of many common issues, for example a blank paywall, a screen that closes, a failed purchase or a deeplink that does not open. If the issue continues, send its findings with your report.
</Callout>

If you’re experiencing an issue with a Screen created in the **Purchasely Screen Composer**, please provide the following details so our support team can investigate and assist you as quickly as possible.

## 🔗 Screen Reference

* **Link to the Screen in the Purchasely Console:**  
  _(Example:[https://console.purchasely.io/screens/...](https://console.purchasely.io/screens/...))_

## 👀 Observed Behavior

* Describe what you are observing in your app (e.g., layout misalignment, missing component, wrong offer displayed, app crash, etc.)

## 🎯 Expected Behavior

* Describe what you expected to happen or appear on screen.

## 🪄 Steps to Reproduce

* Provide clear, step-by-step instructions that lead to the issue.  
  _(Example: Open app → Tap “Subscribe” → Screen fails to load → Error appears)_

## 📸 Visual Evidence

* Attach **screenshots** and/or a **screen recording** of the behavior.  
  _(If possible, show both light and dark mode views.)_

## 📱 Display Configuration

Please specify **how the Screen is displayed** in your app:

* **Display method:** _(Placement / deeplink / programmatic call / inline paywall / SDK UIHandler, etc.)_
* **Detailed information:**
  * Placement name or ID
  * Deeplink used (if applicable)
  * QR code or test link
  * SDK method or integration point used

## ⚙️ Environment Details

Please include details about your setup:

* **App name and platform:** iOS / Android / Web / React Native / Flutter / Cordova
* **SDK version:**
* **App version:**
* **Environment:** Production / Sandbox / Staging
* **Screen type:** Paywall / Onboarding / Survey / etc.
* **Configuration:** Placement / Audience / Flow / etc.

## 🧾 Additional Context

* Has this screen worked as expected before?
* Is the issue visible for all users or specific ones (device, language, eligibility, entitlement, etc.)?
* Any error message or console/logcat output?  
  _(Attach or paste relevant logs if available.)_

***

💡 **Tip:**  
If you can reproduce the issue consistently, please share a **video** and **screenshot** showing both:

1. The behavior in your app
2. The **Screen configuration** in the Purchasely Console

This helps us identify and fix issues much faster.
