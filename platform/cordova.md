# Purchasely Cordova SDK Documentation

This guide covers the Purchasely **Cordova** SDK **v6** for JavaScript apps. Purchasely displays **Screens** and **Presentations** configured in the Console through placements, direct `presentationId` lookups, campaigns, and deeplinks. The Cordova plugin bridges to the native iOS and Android Purchasely SDKs through `cordova.exec`.

> 🤖 Install the [Purchasely CLI](https://docs.purchasely.com/docs/cli), then run `purchasely ai install`, for integration, review, debug and migration. It gives your AI coding assistant the `purchasely-integrate`, `purchasely-review`, `purchasely-debug` and `purchasely-migrate` skills.

> 📘 SDK v6 — what changed
>
> v6 is a major release with breaking changes, at parity with the React Native and Flutter SDKs: it introduces a **fluent builder API** (`Purchasely.builder(apiKey)`, `Purchasely.presentation`, `Purchasely.interceptAction(kind, handler)`). The v5 flat presentation methods (`fetchPresentation*`, `present*`) and the single global action interceptor are **removed, not deprecated**. Other breaking changes: the **default running mode is now `Observer`** (set `RunningMode.full` to let Purchasely handle purchases), the dismiss outcome is a 5-field object with a string `purchaseResult` (no legacy `result` field), the deeplink methods were renamed (`allowDeeplink` / `handleDeeplink`), `setDefaultPresentationResultHandler` became `setDefaultPresentationDismissHandler`, `synchronize` now reports completion, and `presentSubscriptions` was removed entirely. See the [v5→v6 migration guide](https://docs.purchasely.com/migrating-from-v5-to-v6-cordova).

---

## Table of Contents

1. [Requirements](#requirements)
2. [Installation](#installation)
3. [SDK Initialization](#sdk-initialization)
4. [Displaying Paywalls](#displaying-paywalls)
5. [Action Interceptor](#action-interceptor)
6. [Processing Transactions](#processing-transactions)
7. [Pre-fetching Screens](#pre-fetching-screens)
8. [Default Presentation Dismiss Handler](#default-presentation-dismiss-handler)
9. [User Identification](#user-identification)
10. [Subscription Status & Entitlements](#subscription-status--entitlements)
11. [Custom User Attributes](#custom-user-attributes)
12. [Event Listeners](#event-listeners)
13. [Forms](#forms)
14. [Deeplinks Management](#deeplinks-management)
15. [Platform-Specific Features](#platform-specific-features)
16. [Troubleshooting](#troubleshooting)
17. [Additional Resources](#additional-resources)

---

## Requirements

| Requirement | iOS | Android |
|-------------|-----|---------|
| Minimum OS version | 13.4 | API 23 |
| compileSdkVersion | — | 36 |
| targetSdkVersion | — | 35 |
| Cordova | `cordova` ≥ 11 | `cordova-android` ≥ 12 |

The v6 native Android SDK is built with Kotlin 2.2.x and `compileSdk 36`; make sure your Cordova Android toolchain provides them (see [Android Setup](#android-setup)).

---

## Installation

The Purchasely Cordova SDK is split into two plugins. **Both must be pinned to the exact same version.**

```shell
cordova plugin add @purchasely/cordova-plugin-purchasely@6.4.0
cordova plugin add @purchasely/cordova-plugin-purchasely-google@6.4.0
```

| Plugin | Purpose |
|--------|---------|
| `@purchasely/cordova-plugin-purchasely` | Main plugin (iOS + Android). Required. |
| `@purchasely/cordova-plugin-purchasely-google` | Google Play Billing support on Android. Required for purchases on the Google Play Store. |

These plugins pull the native SDKs:

| Platform | Native artifact |
|----------|-----------------|
| iOS | `Purchasely-iOS` `6.4.0` (Swift Package Manager) |
| Android | `io.purchasely:core:6.4.0` + `io.purchasely:google-play:6.4.0` (Maven Central) |

> There is **no video player plugin on Cordova** — the `io.purchasely:player` artifact is not bridged.

### iOS Setup

Use `cordova-ios` 8 or later: it gets the Purchasely iOS SDK with Swift Package Manager. An older version uses CocoaPods, where the last version of the Purchasely SDK is 6.3.0. Set the minimum iOS version in your `config.xml`:

```xml
<platform name="ios">
  <preference name="deployment-target" value="13.4" />
</platform>
```

### Android Setup

Make sure your project resolves dependencies from Maven Central and targets the SDK levels required by v6:

```groovy
// android build.gradle
buildscript {
    ext {
        minSdkVersion = 23      // must not be below 23
        compileSdkVersion = 36
        targetSdkVersion = 35
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}
```

> 📘 Google Play Billing
>
> `@purchasely/cordova-plugin-purchasely-google` pulls Google Play Billing Client v8 (`com.android.billingclient:billing:8.x`) transitively. Do not force an older billing dependency into your project.

### Android Dependencies

> ⚠️ The main plugin (`@purchasely/cordova-plugin-purchasely`) does **NOT** include store implementations by default. This modular architecture lets you include only the stores you need and avoids dependency conflicts. When you pass `['Google']` as the stores parameter, the SDK looks for the Google Play Billing dependency at runtime — without it, purchases fail on Android.

#### Version matching (critical)

> ⚠️ **Every `io.purchasely:*` dependency must resolve to the same version.** A stray mismatched version can rank differently in Gradle and silently upgrade `core`, producing a `NoSuchMethodError` at runtime. Keep both plugins on the same version string.

```json
// package.json
"dependencies": {
  "@purchasely/cordova-plugin-purchasely": "6.4.0",
  "@purchasely/cordova-plugin-purchasely-google": "6.4.0"
}
```

### API Key

Find your API key in the Console under [App settings / Backend & SDK configuration](https://console.purchasely.io/settings?step=backend-sdk).

---

## SDK Initialization

Initialize Purchasely as early as possible in your app lifecycle (e.g. on `deviceready`). `start()` does not block, so you can call other SDK methods right after. v6 offers two equivalent forms: the fluent **builder** (recommended, parity with the React Native/Flutter SDKs) or an **options object**.

```javascript
// Recommended — fluent builder, resolves a Promise<boolean>
const isConfigured = await Purchasely.builder('YOUR_API_KEY')
    .appUserId(null)                            // user id if the user is already known
    .stores([Purchasely.Store.google])          // Store.google | .huawei | .amazon
    .storekitVersion(Purchasely.StorekitVersion.storeKit2) // iOS only
    .logLevel(Purchasely.LogLevel.DEBUG)        // set to ERROR in production
    .runningMode(Purchasely.RunningMode.full)   // ⚠️ default is now observer — set .full to handle purchases
    .allowDeeplink(true)                        // optional, default true
    .allowCampaigns(true)                       // optional, default true
    .start();
```

```javascript
// Equivalent — options object, with the (success, error) callback style
Purchasely.start(
    {
        apiKey: 'YOUR_API_KEY',
        stores: [Purchasely.Store.google],
        storeKit1: false,                          // iOS only — true = StoreKit 1, false = StoreKit 2
        appUserId: null,
        logLevel: Purchasely.LogLevel.DEBUG,       // set to ERROR in production
        runningMode: Purchasely.RunningMode.full,  // ⚠️ default is now observer — set .full to handle purchases
    },
    (isConfigured) => {
        // Purchasely is started
    },
    (error) => {
        console.error('Purchasely start failed: ' + error);
    }
);
```

### Running modes

> 🚧 Major v6 change — the default running mode is now `Observer`
>
> In v5 the implicit default was `Full`. In **v6 the native default is `Observer`** (Purchasely observes transactions but does not process them). **If you want Purchasely to handle the purchase flow and validate receipts, you must pass `Purchasely.RunningMode.full` explicitly.** In `Observer` mode, presentations **no longer auto-close** after a purchase or restore — close them yourself (see [Processing Transactions](#processing-transactions)).

`RunningMode` values are **name strings**, not numeric constants — the native iOS and Android enums use different raw values, so the bridge maps by name.

| Mode | Value | Use when |
|------|-------|----------|
| `Purchasely.RunningMode.full` | `'full'` | Purchasely handles store purchases and receipt validation. Pass this explicitly. |
| `Purchasely.RunningMode.observer` | `'observer'` | Your app owns purchases; Purchasely observes transactions and displays Console-driven Screens. Default. |

> ⚠️ `Purchasely.RunningMode.paywallObserver` and `.transactionOnly` were **removed** in v6 — use `Purchasely.RunningMode.observer`.

### Log levels

`Purchasely.LogLevel.DEBUG` `INFO` `WARN` `ERROR`. Use `DEBUG` during integration and `ERROR` in production.

---

## Displaying Paywalls

Purchasely paywalls are displayed through **placements**. A placement is a logical location in your app (onboarding, settings, a premium feature…) that the Console maps to a Screen, an A/B test, or a campaign.

`Purchasely.presentation` is the entry point (a presentation builder). Pick a source — `.placement(id)`, `.screen(id)`, `.defaultSource()` (or the `.default()` alias) — chain any options, then `.build()` to get a **request** and call `.display([transition])` on it. `display()` resolves at **dismiss** with the 5-field outcome. The v5 flat `present*` / `fetchPresentation*` methods are **removed with no alias**.

### Display a placement

```javascript
const outcome = await Purchasely.presentation
    .placement('ONBOARDING')          // placementId
    .contentId(null)                  // optional
    .build()
    .display(Purchasely.TransitionType.fullScreen);

if (outcome.purchaseResult === 'purchased') {
    console.log('User purchased ' + (outcome.plan && outcome.plan.name));
    // Update entitlements to unlock content
} else if (outcome.purchaseResult === 'restored') {
    console.log('User restored their purchases');
    // Update entitlements to unlock content
} else if (outcome.purchaseResult === 'cancelled') {
    console.log('User cancelled');
} else if (outcome.error) {
    console.log('Error displaying paywall: ' + outcome.error.message);
}
```

### Display a specific Screen

```javascript
const outcome = await Purchasely.presentation
    .screen('screen_abc123')          // presentationId (Console Screen id)
    .contentId(null)
    .build()
    .display(Purchasely.TransitionType.fullScreen);
```

### The display outcome

`.display()` resolves (or the `(success, error)` callback style receives) a single outcome object — **there is no legacy `result` field**:

| Field | Description |
|-------|-------------|
| `presentation` | The presentation that produced the outcome (`screenId`, `placementId`, `campaignId`, …). `screenId` is authoritative. |
| `purchaseResult` | String form: `'purchased'` \| `'cancelled'` \| `'restored'` — omitted (`null`) when no purchase happened. |
| `plan` | The purchased/restored plan (`vendorId`, `name`, …) when applicable. |
| `closeReason` | Why the Screen closed — compare against `Purchasely.CloseReason.button` / `.backSystem` / `.programmatic` (don't hardcode the raw string: `backSystem`'s wire value is `'back_system'`). `null` after a purchase. |
| `error` | Populated when the presentation failed to load/display; mutually exclusive with `closeReason`. |

### Pre-fetching, closing and navigating back

```javascript
const request = Purchasely.presentation.placement('ONBOARDING').build();

const loaded = await request.preload();      // fetch without displaying
const outcome = await loaded.display();      // display the exact presentation that was preloaded

request.close();  // dismisses via closeAllScreens() — closes every displayed Screen on Cordova
request.back();   // navigate back inside a multi-step (Flow) presentation
```

> 📘 `onLoaded` only fires on the `preload()` path
>
> The builder's `.onLoaded((presentation, error) => {})` callback fires once the screen has finished loading — but only when you call `preload()` first. A bare `display()` has no separate "loaded" event; it goes straight to `.onPresented(...)`.

---

## Action Interceptor

Intercept user actions on a paywall to run your own logic (custom login, custom purchase flow, analytics…). v6 registers **one handler per action kind** with `Purchasely.interceptAction(kind, handler)` — there is no single global interceptor. The handler receives `(info, parameters)` and returns, or resolves a `Promise` to, a `Purchasely.InterceptResult`:

* `Purchasely.InterceptResult.success` — you handled the action; the chain advances.
* `Purchasely.InterceptResult.failed` — you tried but failed; remaining actions are skipped.
* `Purchasely.InterceptResult.notHandled` — you decline; the SDK runs its default behavior.

```javascript
Purchasely.interceptAction(Purchasely.PresentationAction.navigate, (info, parameters) => {
    console.log('Navigate to ' + parameters.title + ' ' + parameters.url);
    window.open(parameters.url, '_system');
    return Purchasely.InterceptResult.notHandled;
});

Purchasely.interceptAction(Purchasely.PresentationAction.login, (info, parameters) => {
    return new Promise((resolve) => {
        // Present your own login screen, then update Purchasely
        Purchasely.closeAllScreens();
        Purchasely.userLogin('MY_USER_ID', () => {
            resolve(Purchasely.InterceptResult.success);
        });
    });
});

Purchasely.interceptAction(Purchasely.PresentationAction.purchase, (info, parameters) => {
    // To intercept the purchase, close the paywall and show your own flow
    Purchasely.closeAllScreens();
    return Purchasely.InterceptResult.success;
});

// Cleanup
Purchasely.removeActionInterceptor(Purchasely.PresentationAction.purchase);
Purchasely.removeAllActionInterceptors();
```

### Available actions

`Purchasely.PresentationAction` keys are **camelCase** (the wire values stay snake_case internally — always reference the constant, never the raw string):

| Action | Description |
|--------|-------------|
| `Purchasely.PresentationAction.purchase` | User tapped a purchase button. |
| `Purchasely.PresentationAction.restore` | User tapped restore. |
| `Purchasely.PresentationAction.login` | User tapped the *Already subscribed? Sign-in* button. |
| `Purchasely.PresentationAction.close` | User tapped close. |
| `Purchasely.PresentationAction.closeAll` | Close all Purchasely Screens. |
| `Purchasely.PresentationAction.navigate` | Navigate to an external URL (`parameters.url`, `parameters.title`). |
| `Purchasely.PresentationAction.openPresentation` | Open another presentation. |
| `Purchasely.PresentationAction.openPlacement` | Open another placement. |
| `Purchasely.PresentationAction.promoCode` | Redeem a promo code. |
| `Purchasely.PresentationAction.webCheckout` | Open a web checkout. |

> **Important**: always return (or resolve to) a `Purchasely.InterceptResult` from every code path in your handler, or the paywall stays blocked.

---

## Processing Transactions

### Full mode

In `Full` mode the SDK launches the native purchase flow automatically when the user taps a purchase button, validates the receipt, and manages the transaction. You only need to react to the display outcome and refresh your entitlements.

### Observer mode

In `Observer` mode you run purchases with your own billing system and use Purchasely for the paywall UI. Intercept `purchase` / `restore` and run your flow; when you acknowledge the success of a purchase, the SDK calls `synchronize()` automatically so Purchasely receives the transaction. After a restore, the SDK does this on Android only: on iOS, call `synchronize()` in your restore interceptor. Close the paywall yourself (Observer mode does not auto-close):

```javascript
Purchasely.interceptAction(Purchasely.PresentationAction.purchase, (info, parameters) => {
    const storeProductId = parameters.plan.productId;

    return new Promise((resolve) => {
        MyPurchaseSystem.purchase(storeProductId,
            () => {
                // SDK auto-synchronizes on success in observer mode
                Purchasely.closeAllScreens();               // Observer mode does not auto-close
                resolve(Purchasely.InterceptResult.success); // you handled the purchase
            },
            () => resolve(Purchasely.InterceptResult.failed)
        );
    });
});

Purchasely.interceptAction(Purchasely.PresentationAction.restore, (info, parameters) => {
    return new Promise((resolve) => {
        MyPurchaseSystem.restore(
            () => {
                if (cordova.platformId === 'ios') {
                    // On iOS, the SDK does not synchronize after a restore: call it yourself
                    Purchasely.synchronize();
                }
                Purchasely.closeAllScreens();
                resolve(Purchasely.InterceptResult.success);
            },
            () => resolve(Purchasely.InterceptResult.failed)
        );
    });
});
```

### `synchronize` reports completion

In v6, `synchronize` accepts optional success / error callbacks and resolves when the native synchronization completes (the v5 fire-and-forget behavior is gone). Calling `Purchasely.synchronize()` with no arguments still works. Call this manually for transactions completed outside the interceptor, and in your restore interceptor on iOS. In observer mode, the SDK synchronizes for you after a purchase, and after a restore on Android only.

```javascript
Purchasely.synchronize(
    () => console.log('Purchasely synchronized'),
    (error) => console.error('Sync failed: ' + error)
);
```

### Programmatic purchase & restore

```javascript
// Purchase a plan directly by its Console vendor id
Purchasely.purchaseWithPlanVendorId(
    'PURCHASELY_PLUS_YEARLY', // plan vendor id
    null,                     // offer id (optional)
    null,                     // content id (optional)
    (plan) => console.log('Purchased ' + plan.vendorId),
    (error) => console.error(error)
);

// Restore previous purchases
Purchasely.restoreAllProducts(
    () => console.log('Purchases restored'),
    (error) => console.error(error)
);
```

---

## Pre-fetching Screens

Fetch a Screen from the network before displaying it — useful to display only once loaded, handle network errors gracefully, or pre-load during onboarding. Build the same request the [presentation builder](#displaying-paywalls) uses, but call `.preload()` before `.display()`:

```javascript
const request = Purchasely.presentation.placement('ONBOARDING').build();

const loaded = await request.preload(); // fetches without displaying
// loaded also exposes display()/close()/back(), so you can call loaded.display() directly

const outcome = await request.display(); // re-displays the exact presentation that was preloaded
if (outcome.purchaseResult === 'cancelled') {
    console.log('User cancelled');
} else if (outcome.purchaseResult === 'purchased' || outcome.purchaseResult === 'restored') {
    console.log('User purchased ' + (outcome.plan && outcome.plan.name));
}
```

### Presentation types

`loaded.type` (and `presentation.type` on any resolved outcome) is one of `Purchasely.PresentationType`:

| Type | Value | Description |
|------|-------|-------------|
| `Purchasely.PresentationType.normal` | `0` | The default Purchasely Screen. |
| `Purchasely.PresentationType.fallback` | `1` | A Screen, but not the requested one (it could not be found). |
| `Purchasely.PresentationType.deactivated` | `2` | No paywall configured for this placement (e.g. an inactive A/B test or audience). |
| `Purchasely.PresentationType.client` | `3` | Build-Your-Own-Screen (BYOS) — use the list of plans to build your own UI. |

---

## Default Presentation Dismiss Handler

When a Screen is opened by the SDK itself — a **campaign**, a **deeplink**, or a **Promoted In-App Purchase** — your app does not instantiate it, so no per-display callback fires. Register a default dismiss handler to receive the outcome:

```javascript
Purchasely.setDefaultPresentationDismissHandler((outcome) => {
    // `presentation` identifies which campaign/deeplink closed.
    console.log('Dismissed: ' + (outcome.presentation && outcome.presentation.screenId));
    console.log('Purchase: ' + outcome.purchaseResult + ' / close: ' + outcome.closeReason);

    if ((outcome.purchaseResult === 'purchased' || outcome.purchaseResult === 'restored') && outcome.plan != null) {
        console.log('Purchased ' + outcome.plan.vendorId);
        // Update entitlements
    }
});
```

> 📘 Renamed in v6
>
> `setDefaultPresentationDismissHandler` replaces v5's `setDefaultPresentationResultHandler` (breaking change, no alias). The callback now receives the same 5-field outcome as `display()` (`presentation`, `purchaseResult`, `plan`, `closeReason`, `error`) instead of the legacy `(result, plan)` shape — there is **no legacy `result` field**.

---

## User Identification

Provide your own user id so purchases and subscriptions follow the user across devices instead of being tied to an anonymous, device-bound id.

```javascript
// Authenticate a user
Purchasely.userLogin('123456789', (shouldRefresh) => {
    if (shouldRefresh) {
        // Call your backend to refresh user entitlements
    }
});

// Sign out — clears the user id and custom attributes
Purchasely.userLogout();
```

> 🚧 From SDK 6.4.0, when a user is logged in and you call `userLogin` with another user, the SDK logs the first user out and clears their attributes. Set the attributes of the new user **after** `userLogin`.

Retrieve the auto-generated anonymous id when needed:

```javascript
Purchasely.getAnonymousUserId((anonymousId) => {
    console.log('Anonymous id: ' + anonymousId);
});
```

---

## Subscription Status & Entitlements

Fetch the user's active subscriptions to manage entitlements at the app level:

```javascript
Purchasely.userSubscriptions(
    (subscriptions) => {
        subscriptions.forEach((sub) => {
            console.log('Plan: ' + sub.plan.vendorId);
            console.log('Source: ' + sub.subscriptionSource);
        });
    },
    (error) => console.log(error)
);
```

> **Note**: there is a few-seconds delay before `userSubscriptions()` reflects a purchase or restoration. If you call it right after a purchase, wait ~3 seconds.

Retrieve past (expired) subscriptions for analytics and re-engagement:

```javascript
Purchasely.userSubscriptionsHistory(
    (history) => console.log('Past subscriptions: ' + history.length),
    (error) => console.log(error)
);
```

> 📘 Removed in v6
>
> The native subscriptions-list / cancellation UI was removed from both SDKs, so `Purchasely.presentSubscriptions()` was **removed entirely** — it is no longer a no-op, the method no longer exists. Build your own management screen from `userSubscriptions()` / `userSubscriptionsHistory()`.

---

## Custom User Attributes

Set, retrieve and clear custom attributes to segment users and build audiences. Each setter takes an optional `DataProcessingLegalBasis` (`essential` / `optional`).

```javascript
// Set attributes
Purchasely.setUserAttributeWithString('favorite_spirit', 'gin', Purchasely.DataProcessingLegalBasis.essential);
Purchasely.setUserAttributeWithBoolean('newsletter', true);
Purchasely.setUserAttributeWithInt('viewed_articles', 7);
Purchasely.setUserAttributeWithDouble('avg_session', 4.5);
Purchasely.setUserAttributeWithDate('signup_date', new Date().toISOString());

// Retrieve an attribute
Purchasely.userAttribute('favorite_spirit', (value) => {
    console.log('favorite_spirit = ' + value);
});

// Increment / decrement a counter (the step defaults to 1 when omitted)
Purchasely.incrementUserAttribute('viewed_articles');      // +1
Purchasely.decrementUserAttribute('viewed_articles', 2);   // -2

// Clear
Purchasely.clearUserAttribute('favorite_spirit');
Purchasely.clearUserAttributes();
```

Array variants are available too: `setUserAttributeWithStringArray`, `setUserAttributeWithIntArray`, `setUserAttributeWithDoubleArray`, `setUserAttributeWithBooleanArray`.

> **Note**: `Purchasely.userLogout()` clears all custom user attributes.

### Third-party attributes

Forward an analytics SDK id to Purchasely with `setAttribute`:

```javascript
Purchasely.setAttribute(Purchasely.Attribute.AMPLITUDE_USER_ID, 'amplitude_user_id');
```

---

## Event Listeners

Forward Purchasely UI/SDK events to your own analytics. Set the listener after starting the SDK.

```javascript
Purchasely.addEventListener((event) => {
    console.log('Event: ' + event.name);
    console.log('Properties: ' + JSON.stringify(event.properties));
    // Analytics.track(event.name, event.properties);
});

// Remove it when no longer needed
Purchasely.removeEventListener();
```

UI/SDK events are computed by the Purchasely Platform for conversion KPIs but cannot be routed to third-party integrations from the Console — forward them yourself if you need them in your analytics.

You can also listen for custom user attribute changes (e.g. from in-Screen surveys):

```javascript
Purchasely.addUserAttributeListener((change) => {
    console.log(change.action + ' ' + change.key); // Purchasely.UserAttributeAction.ADD | REMOVE
});
```

### Custom Events (SDK 6.2.0)

Send your own business events to Purchasely with `emit`. Declare each event in the Console, in **Targeting > Events**. The SDK sends only the declared event names, and it compares the names exactly. Custom Events never reach your event listener. See [Custom Events](https://docs.purchasely.com/docs/custom-events).

```javascript
Purchasely.emit('recipe_viewed', { recipe_id: 42, title: 'Ratatouille' });
Purchasely.emit('checkout_started');

// Optional success and error callbacks
Purchasely.emit('recipe_viewed', { recipe_id: 42 },
    () => console.log('Event accepted'),
    (error) => console.error(error)
);
```

The plugin checks no property type: the backend casts each value to the type that you declare in the Console. Pass a date as an ISO 8601 string.

---

## Forms

From SDK 6.4.0, a Screen can contain a [form](https://docs.purchasely.com/docs/forms): text fields, switches and radio buttons that the user sends with a **Submit form** button. Set a form listener to receive all the values of the form in one call.

```javascript
Purchasely.addFormListener(
  function (form) {
    if (form.formId !== 'onboarding_profile') return;
    var firstName = form.values.first_name; // undefined when the field is empty
    var newsletter = form.values.newsletter === true;
    // Save the profile in your backend
  },
  function (error) { console.error('Form listener error:', error); }
);
```

- The SDK calls the listener after it saved the user attributes of the form. The next action of the button does not wait for your listener.
- The key of each value is the name of the field. A text field gives a string, a switch a boolean, radio buttons a string, a quiz with several answers a list of strings. An empty or hidden text field gives no key.
- Each quiz is also a form, with the form id `<quiz id>_form`.
- There is one listener: a new one replaces the previous one. Remove it with `Purchasely.removeFormListener()`.

See [Receive form values in your app](https://docs.purchasely.com/docs/receiving-form-values).

---

## Deeplinks Management

To let Purchasely display Screens via deeplinks:

### Pass the deeplink to the SDK

```javascript
Purchasely.handleDeeplink('app_scheme://ply/presentations/', (handled) => {
    console.log('Handled by Purchasely? ' + handled);
});
```

Supported formats (`app_scheme` is your declared URL scheme):

```
app_scheme://ply/presentations/PRESENTATION_ID   // a specific Screen
app_scheme://ply/presentations                   // your default Screen
app_scheme://ply/placements/PLACEMENT_ID          // a placement
app_scheme://ply/placements                       // your default placement (Android only)
app_scheme://ply/flows/FLOW_ID                    // a Flow
```

### Defer the display

By **default**, deeplink presentations display immediately. To defer them (e.g. during a splash screen, onboarding, or login), turn the flag off and back on when ready:

```javascript
Purchasely.allowDeeplink(false);
// later, once your app is ready
Purchasely.allowDeeplink(true);
```

### Receive the result

Use [`setDefaultPresentationDismissHandler`](#default-presentation-dismiss-handler) to get the outcome of a Screen opened from a deeplink or campaign.

> 📘 Renamed in v6
>
> v5's `readyToOpenDeeplink(bool)` and `isDeeplinkHandled(url, …)` were **removed** — use `allowDeeplink(bool)` and `handleDeeplink(url, success, error)`.

---

## Platform-Specific Features

### StoreKit selection (iOS)

Select the StoreKit version on iOS with `.storekitVersion()` on the builder (or `storekitVersion` / the legacy `storeKit1` boolean in the options object):

```javascript
await Purchasely.builder('YOUR_API_KEY')
    .storekitVersion(Purchasely.StorekitVersion.storeKit2) // recommended; or .storeKit1
    .logLevel(Purchasely.LogLevel.DEBUG)
    .runningMode(Purchasely.RunningMode.full)
    .start();
```

### Android stores

Pass the store(s) you support in the `stores` array — install the matching dependency for each:

```javascript
['Google']            // Google Play
['Google', 'Huawei']  // multiple stores; the first available on the device is used
```

> **Note**: only `@purchasely/cordova-plugin-purchasely-google` is published for Cordova. For Huawei/Amazon, contact Purchasely support.

### Promotional offers (iOS)

Sign the offer over a purchase context token (SDK 6.2.0):

```javascript
Purchasely.signPromotionalOfferWithToken('store_product_id', 'store_offer_id',
    null, // optional token string, to sign again for the same purchase
    (signature) => {
        // Lowercase UUID. StoreKit 2: appAccountToken. StoreKit 1: applicationUsername.
        console.log(signature.purchaseContextToken);
    },
    (error) => console.error(error)
);
```

Put `purchaseContextToken` in the account field of the purchase. Apple rejects the offer when the value is different. A token that is not a UUID string fails, and the SDK does not sign. On Android the success callback receives no signature (no-op). Promotional offer signing is an Apple-only feature.

`signPromotionalOffer(storeProductId, storeOfferId, success, error)` is deprecated: it signs over the anonymous user id.

### Revoking data-processing consent

```javascript
Purchasely.revokeDataProcessingConsent([
    Purchasely.DataProcessingPurpose.analytics,
    Purchasely.DataProcessingPurpose.refundHandling, // iOS only, SDK 6.2.0
]);
```

Each call replaces the full list of refused purposes. Pass every refused purpose in the same call, and pass `[]` to grant all purposes back. `allNonEssentials` does not include `refundHandling`: add it to the same call when the user refuses it too. Android ignores `refundHandling`.

---

## Troubleshooting

| Symptom | Check |
|---------|-------|
| `SDK not configured` | Call `Purchasely.start(...)` before any other SDK method. |
| Purchases do not validate / paywall does not auto-close after purchase | You are likely in the new default `Observer` mode. Pass `Purchasely.RunningMode.full`. |
| Observer purchase does not update access | The SDK auto-syncs after a purchase, and after a restore on Android only, when your interceptor returns the success result. Call `Purchasely.synchronize()` manually in your restore interceptor on iOS, and for purchases completed outside the interceptor. |
| Purchases not working on Android | Install `@purchasely/cordova-plugin-purchasely-google` and keep every `io.purchasely:*` dependency on the same version. |
| Paywall not displaying | Verify the placement exists in the Console, the SDK is initialized, and the device has network access. |
| Deeplink does nothing | Ensure `Purchasely.allowDeeplink(true)` and that you forward the URL with `handleDeeplink(...)`. |
| `NoSuchMethodError` at runtime (Android) | A mismatched `io.purchasely:*` version outranks the pinned one in Gradle; pin every artifact to the same string (`6.4.0`). |

### Debug logging

```javascript
Purchasely.setLogLevel(Purchasely.LogLevel.DEBUG); // or pass it to start(); use ERROR in production
```

---

## Additional Resources

- [Purchasely Console](https://console.purchasely.io)
- [Migrating from v5 to v6 — Cordova](https://docs.purchasely.com/migrating-from-v5-to-v6-cordova)
- [NPM — main plugin](https://www.npmjs.com/package/@purchasely/cordova-plugin-purchasely)
- [Purchasely Documentation](https://docs.purchasely.com)
