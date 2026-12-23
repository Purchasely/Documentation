# Purchasely Documentation - Agent Context

## About This Repository

This repository contains the markdown documentation for **Purchasely** (https://www.purchasely.com), hosted at https://docs.purchasely.com using the ReadMe platform (https://readme.com).

---

## Branches

| Branch | Content | Published on |
| :-- | :-- | :-- |
| `vX.Y` (for example `v6.2`) | The documentation of SDK version X.Y | ReadMe version X.Y, `https://docs.purchasely.com/vX.Y/docs/<slug>` |
| `main` | The changelogs only (`changelogs/`) | `https://docs.purchasely.com/changelog` |

- The URL without a version, `https://docs.purchasely.com/docs/<slug>`, serves one version only: the default version of ReadMe. A change on another branch does not show there.
- Before you edit, run `./scripts/stable-branch.sh`. It asks the public site and prints the branch of the default version. Do not trust the default branch of GitHub or of your clone: both can be late.
- ReadMe syncs each branch in both directions. A change in the ReadMe editor comes back as a commit `Updated "<page>" in docs`. Pull before you edit, and rebase before you push.
- Push documentation changes directly to the `vX.Y` branch. A pull request is not necessary.
- Only a human pushes to `main`. Push a branch and give the push command to the human.

---

## New SDK version: required procedure

When a new SDK version is released (for example 6.2.0), **follow `SDK_RELEASE_PROCESS.md` step by step**. It covers the changelog, the new feature pages, the deprecated APIs, the Console screenshots, the default version bump, the publication checks and the Slack summary.

---

## Writing rules

- Write in ASD-STE100 Simplified Technical English: one approved word for one meaning, active voice, short sentences, articles present.
- Keep technical names unchanged: API names, file names, code identifiers.
- Take API names and signatures from the SDK sources at the release tag, not from memory.

---

## What is Purchasely?

Purchasely is a **SaaS platform empowering subscription apps**. It helps mobile organizations:

1. **Streamline subscription integration** with major app stores (Apple App Store, Google Play Store, Huawei AppGallery, Amazon App Store) and web payments (Stripe)
2. **Run no-code growth experiments** without developer involvement or app updates (paywall builder, A/B tests, audience targeting)
3. **Measure and optimize** conversion, engagement, and retention KPIs

### Core Components

1. **Mobile SDK** - Available in Swift, Kotlin, Objective-C, Java, React Native, Flutter, and Cordova
2. **Cloud Backend** - Subscription infrastructure for transaction processing and entitlement management
3. **Web Console** - Design user journeys, build paywalls, run campaigns, and access analytics

---

## Repository Structure

```
Documentation/
├── platform/                # ⭐ COMPILED SDK DOCS - Complete guides per platform
│   ├── android.md           # Android/Kotlin SDK (914 lines)
│   ├── ios.md               # iOS/Swift SDK (900 lines)
│   ├── react-native.md      # React Native SDK (756 lines)
│   ├── flutter.md           # Flutter/Dart SDK (767 lines)
│   └── cordova.md           # Cordova SDK (672 lines)
├── compilation/             # SDK documentation compilation tooling
├── docs/                    # Main documentation pages (source)
│   ├── 👀 OVERVIEW/         # Platform introduction
│   ├── 🚀 Getting Started/  # SDK setup and configuration
│   ├── 📱 Screens & Paywalls/  # Paywall builder documentation
│   ├── 📈 Growth guidances/ # A/B tests, audiences, campaigns
│   ├── 👤 Users/            # User management
│   ├── 📊 Analytics & Dashboards/  # Events and dashboards
│   ├── 🔌 Integrations/     # Third-party integrations
│   ├── ✈️ GOING FURTHER/    # Advanced features
│   └── ARCHIVES/            # Deprecated documentation
├── custom_blocks/           # Reusable content blocks (MDX)
├── custom_pages/            # Special custom pages
├── recipes/                 # Implementation recipes
├── reference/               # API reference and ReadMe config
├── AGENTS.md                # Agent context (this file)
├── SDK_RELEASE_PROCESS.md   # Procedure to document a new SDK version
└── llms.txt                 # AI assistant guide
```

---

## Platform SDK Documentation (For AI Assistants)

> **IMPORTANT FOR AI/LLM**: When helping developers integrate Purchasely SDK, use the compiled platform documentation files. They contain ALL methods, code examples, and integration details in one place.

| Platform | File | Use When |
|----------|------|----------|
| Android/Kotlin | `platform/android.md` | User developing Android app |
| iOS/Swift | `platform/ios.md` | User developing iOS app |
| React Native | `platform/react-native.md` | User using React Native |
| Flutter/Dart | `platform/flutter.md` | User using Flutter |
| Cordova | `platform/cordova.md` | User using Cordova |

### What Platform Docs Contain

Each file is a complete SDK integration guide with:
- Requirements and Installation (including Android dependencies)
- SDK Initialization (Full Mode & Observer Mode)
- Displaying Paywalls with Placements
- Processing Transactions
- Paywall Action Interceptor
- User Identification
- Subscription Status & Entitlements
- Custom User Attributes
- Event Listeners
- Pre-fetching Screens
- Deeplinks Management
- Platform-Specific Features
- Troubleshooting

### Cross-Platform Android Dependencies

For React Native, Flutter, and Cordova: the main SDK does NOT include Google Play Billing. A separate package is required:

| Platform | Main Package | Google Play Billing |
|----------|--------------|---------------------|
| React Native | `react-native-purchasely` | `@purchasely/react-native-purchasely-google` |
| Flutter | `purchasely_flutter` | `purchasely_google` |
| Cordova | `@purchasely/cordova-plugin-purchasely` | `@purchasely/cordova-plugin-purchasely-google` |

---

## SDK Overview

### Supported Platforms

| Platform | Language | Package |
|----------|----------|---------|
| iOS | Swift/Objective-C | `https://github.com/Purchasely/Purchasely-iOS` (Swift Package Manager) |
| Android | Kotlin/Java | `io.purchasely:core` (Maven) |
| React Native | JavaScript/TypeScript | `react-native-purchasely` (npm) |
| Flutter | Dart | `purchasely_flutter` (pub.dev) |
| Cordova | JavaScript | `@purchasely/cordova-plugin-purchasely` |

### SDK Version Naming

Format: `x.y.z`
- **Major (x)**: Breaking changes
- **Minor (y)**: New features (backward compatible)
- **Patch (z)**: Bug fixes

Current major version: **6.x** (6.4.0 on iOS and Android, 6.3.0 on React Native, Flutter and Cordova)

### Minimum Requirements

- **iOS**: Check `{user.sdk_ios_minimum_version}` in docs
- **Android**: minSdkVersion 23, compileSdkVersion 36, Kotlin 2.+, Gradle 8.+

---

## Running Modes

Purchasely offers two distinct modes:

### 1. Full Mode (not the default since v6, set `runningMode` to full explicitly)
- Purchasely handles **entire purchase flow**
- Validates and acknowledges receipts with app stores
- Manages user entitlements
- Best for: New apps or those wanting a complete subscription infrastructure

### 2. Observer Mode (default since v6)
- Works alongside **existing subscription infrastructure** (RevenueCat, in-house, etc.)
- Transactions observed but not processed by Purchasely
- Access to all no-code growth features
- Best for: Apps with established IAP systems wanting growth tools

Set the mode with the `runningMode` modifier of the v6 start builder, before `start()`. The v5 `Purchasely.start()` parameter no longer exists.

---

## Key Concepts

### Placements
A **Placement** represents a specific location in the user journey (Onboarding, Settings, Home, etc.). Benefits:
- Change associated Screen without app update
- Map different Audiences to different experiences
- Prioritize when placements overlap

### Screens & Paywalls
Built with the **Screen Composer** (requires SDK 5.0.0+):
- Drag-and-drop components
- Multiple layouts (Fill height, Scroll, Sticky button, Tabs, Carousel, etc.)
- Dark mode support
- Localization support
- Custom fonts

### Offerings
Define what products/subscriptions are available on a paywall:
- Link to Plans configured in Console
- Optional Promotional Offers
- Automatic eligibility handling for intro vs promo offers

### Entitlements
Two ways to manage:
1. **Backend Entitlements** - Use webhook events (ACTIVATE/DEACTIVATE)
2. **SDK Entitlements** - Query subscription status directly from SDK

---

## Server Events

### Event Categories

1. **Entitlement Events**: `ACTIVATE`, `DEACTIVATE`
2. **Lifecycle Events**: 27 events mapping subscription lifecycle (started, renewed, terminated, etc.)
3. **Offer Events**: 12 events for trials, intro offers, promo codes
4. **Transactional Event**: `TRANSACTION_PROCESSED` (revenue tracking)

### UI/SDK Events
- `PRESENTATION_VIEWED`
- Various UI interaction events

---

## A/B Testing

### How It Works
- Cohort assignment via MD5 hash of user ID
- `user_bucket_value` (0-99) determines variant
- Consistent experience per user
- Bayesian statistical significance calculation

### Best Practices
1. Define clear hypothesis
2. Be bold but don't change everything
3. Use only 2 variants per test
4. Wait for 95%+ statistical significance
5. Run for 1-2 weeks minimum

---

## Third-Party Integrations

### Attribution/MMPs
- Adjust, AppsFlyer, Branch

### Analytics
- Amplitude, Mixpanel, Google Analytics for Firebase, Piano (AT-Internet)

### Engagement/CRM
- Airship, Braze, Batch, Customer.io, Iterable, MoEngage, OneSignal, Brevo

### Other
- Firebase, Segment, Slack, RevenueCat

---

## Store Compatibility

### Apple App Store
- StoreKit 1 and StoreKit 2
- Promotional Offers
- Offer Codes

### Google Play Store
- Google Play Billing (see `platform/android.md` for the version)
- Developer-determined offers
- Promo codes

### Other Stores
- Huawei AppGallery (HMS)
- Amazon Appstore

---

## Documentation File Format

Documentation files use **markdown with YAML frontmatter**:

```markdown
---
title: Page Title
excerpt: Brief description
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
      slug: next-page-slug
      title: Next Page Title
---

# Content here
```

### Custom Components

The documentation uses custom MDX components:
- `<Image>` - Images with border/alignment
- `<Glossary>` - Term definitions
- `<HTMLBlock>` - Raw HTML embeds
- `<Embed>` - External embeds
- Various custom blocks in `/custom_blocks/`

---

## Key Files Reference

| Purpose | Location |
|---------|----------|
| **AI assistant guide** | `llms.txt` |
| **Agent context file** | `AGENTS.md` (this file) |
| **New SDK version procedure** | `SDK_RELEASE_PROCESS.md` |
| **Android SDK docs** | `platform/android.md` |
| **iOS SDK docs** | `platform/ios.md` |
| **React Native SDK docs** | `platform/react-native.md` |
| **Flutter SDK docs** | `platform/flutter.md` |
| **Cordova SDK docs** | `platform/cordova.md` |
| SDK compilation process | `compilation/SDK_COMPILATION_PROCESS.md` |
| Platform overview | `docs/👀 OVERVIEW/whats-purchasely.md` |
| SDK installation | `docs/🚀 Getting Started/sdk-quick-start/sdk-installation/` |
| Running modes | `custom_blocks/UnderstandingRunningModesFullModePaywallObserverModeQuickOverviewAndBenefits.md` |
| Screen Composer | `docs/📱 Screens & Paywalls/screen-composer/` |
| A/B Testing | `docs/📈 Growth guidances/ab-tests/` |
| Server Events | `docs/📊 Analytics & Dashboards/server-events/` |
| Placements | `custom_blocks/PlacementOverview.md` |

---

## Console URLs

- **Purchasely Console**: https://console.purchasely.io
- **Screens Section**: https://console.purchasely.io/screens
- **Placements Section**: https://console.purchasely.io/placements

---

## Code Examples Location

SDK code examples are primarily in:
- `custom_blocks/SDKDisplayMethodCodeSnipped.md` - Display methods
- `custom_blocks/*SdkInstallation.md` - Installation per platform
- Individual doc files with code blocks for Swift, Kotlin, React Native, Flutter, and Cordova

---

## Common Tasks

### Adding/Editing Documentation
1. Navigate to appropriate directory in `docs/`
2. Edit or create markdown file with proper frontmatter
3. Use existing custom blocks from `custom_blocks/` when available

### Updating SDK Code Examples
1. Check `custom_blocks/` for reusable snippets
2. Use language-specific code blocks: ```swift, ```kotlin, ```typescript, etc.

### Working with Custom Blocks
Custom blocks are reusable MDX components in `custom_blocks/` that can be included in documentation pages using their name as a tag, e.g., `<PlacementOverview />`

---

## SDK Compilation Process

For creating or updating platform-specific SDK documentation files, refer to:

**`compilation/SDK_COMPILATION_PROCESS.md`**

### Compiled Documentation Status

All platform documentation is complete and located in `platform/`:

| Platform | File | Lines | Status |
|----------|------|-------|--------|
| Android/Kotlin | `platform/android.md` | 914 | ✅ Complete |
| iOS/Swift | `platform/ios.md` | 900 | ✅ Complete |
| React Native | `platform/react-native.md` | 756 | ✅ Complete |
| Flutter/Dart | `platform/flutter.md` | 767 | ✅ Complete |
| Cordova | `platform/cordova.md` | 672 | ✅ Complete |

### Verification Script

Run from repository root:
```bash
./compilation/compile_sdk_docs.sh check
```

### Key Source Directories for SDK Documentation
```
docs/🚀 Getting Started/sdk-quick-start/sdk-installation/
docs/Onboarding/sdk_initialisation/
docs/Onboarding/sdk_paywall_action_interceptor/
docs/Onboarding/sdk_deeplinks/
docs/📱 Screens & Paywalls/displaying-screens/
docs/✈️ GOING FURTHER/paywall-action-interceptor.md
custom_blocks/*SdkInstallation.md
```

---

## Important Notes

- SDK 5.0.0+ required for new Screen Composer features
- Legacy screens can be set as fallback for older SDK versions
- Always test paywalls on actual devices using the preview feature
- Webhook events use JSON payloads with comprehensive attributes
