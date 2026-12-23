---
title: 6.4 - Forms
author: Kevin Herembourg
hidden: false
metadata:
  robots: noindex
published_at: '2026-12-22T19:30:00.000Z'
type: added
---
Purchasely SDK 6.4.0 is a minor release that lets you create forms in your Screens: ask your users a question, and use the answers in your app. You build the form in the Console. The SDK shows it, checks the answers and gives them to your app.

This version also adds text fields, gives your app the history of the campaigns of the user, and makes the purchases on Google Play and the flows on iOS more reliable. Read the Behavior Changes section if your app sets user attributes before it calls `userLogin`.

## Highlights

- Forms: your app receives all the answers in one call
- Text fields, with a format check, saved in a custom user attribute
- `ply_campaigns`: the campaigns that served the user, in one built-in attribute
- `EXPERIMENT_EXPOSED` for each step of a flow
- Custom Screens on React Native and Flutter

***

## Version per platform

Detailed changelogs are available on each platform's GitHub repository:

| Platform         | SDK Version                                                            |
| :--------------- | :--------------------------------------------------------------------- |
| **iOS**          | [6.4.0](https://github.com/Purchasely/Purchasely-iOS/releases)         |
| **Android**      | [6.4.0](https://github.com/Purchasely/Purchasely-Android/releases)     |
| **Flutter**      | [6.4.0](https://github.com/Purchasely/Purchasely-Flutter/releases)     |
| **React Native** | [6.4.1](https://github.com/Purchasely/Purchasely-ReactNative/releases) |
| **Cordova**      | [6.4.0](https://github.com/Purchasely/Purchasely-Cordova/releases)     |

**React Native 0.89:** use version 6.4.1 of all the Purchasely packages. With version 6.4.0, an iOS app that uses React Native 0.89 does not compile. You have no code to change.

***

# 🚀 Features

## 📝 Forms

Put text fields, switches and choices in one form with a submit button. When the user submits the form, your app receives all the answers in one call:

<Tabs>
  <Tab title="iOS">
    ```swift
    final class FormObserver: NSObject, PLYFormDelegate {
        func onFormSubmitted(formId: String, values: [String: Any], presentation: PLYPresentation?) {
            let email = values["email"] as? String
            let newsletter = values["newsletter"] as? Bool
        }
    }

    Purchasely.setFormDelegate(FormObserver())
    ```
  </Tab>

  <Tab title="Android">
    ```kotlin
    Purchasely.formListener = object : FormListener {
        override fun onFormSubmitted(formId: String, values: Map<String, Any>, presentation: PLYPresentation?) {
            val email = values["email"] as? String
            val newsletter = values["newsletter"] as? Boolean
        }
    }
    ```
  </Tab>
</Tabs>

- **The SDK checks the answers.** The user cannot submit while a required answer is missing or an answer is not valid.
- **A field can appear for one answer only**, for example a text field after "Other". A hidden field does not block the form, and your app gets no value for it.
- **Each answer has a type.** A switch gives a boolean, a question with several answers gives a list of strings, and any other answer gives a string.
- **Quizzes too.** Your app also gets the answer of a quiz when the user validates it.

The SDK calls your app on the main thread. It keeps the listener until you remove it: `Purchasely.setFormDelegate(nil)` on iOS, `Purchasely.formListener = null` on Android.

React Native, Flutter and Cordova have the same listener: `Purchasely.addFormListener` on React Native and Cordova, `Purchasely.setFormListener` on Flutter. See [Receive form values in your app](doc:receiving-form-values).

New page: [Forms](doc:forms)

## ⌨️ Text Fields

Ask for a name, an email, a phone number, a number, a postal address or a free text, on one or several lines. The SDK opens the correct keyboard, checks the format, and can save the answer in a custom user attribute. This needs no code in your app.

When the attribute already has a value, the field opens with it, for example to edit a profile. You can turn this off in the Console.

You can then use the attribute in an audience, or show it in a Screen with `{{ user.first_name }}`.

On tvOS and Android TV, text fields are read-only.

New page: [Text fields](doc:text-fields)

Reference: [Custom user attributes](doc:custom-user-attributes)

## 🧪 Campaigns and Experiments

The new built-in attribute `ply_campaigns` holds the campaigns that served the user in one list. Each entry gives:

- the campaign and its A/B test variant: `campaign_id`, `experiment_variant_id`
- the first and last exposure: `first_exposed_at`, `last_exposed_at`
- the number of exposures: `exposure_count`
- if the campaign is active, and if the user is in the attribution window: `is_active`, `in_attribution_window`

Campaigns without an A/B test are now in the list too.

In a flow, the SDK now sends `EXPERIMENT_EXPOSED` for each step, with the variant that the user saw.

Reference: [Campaign SDK implementation](doc:campaigns-implementation#campaign-experiments)

## 🧩 Custom Screens on React Native and Flutter

Show a screen of your app, for example a login, inside a flow. It was available on iOS and Android only. You give the SDK one React component or one Dart entrypoint, with `Purchasely.setCustomScreenProvider`, and it shows your screen at the correct step of the flow.

Reference: [BYOS implementation guide](doc:byos-implementation)

***

# ⚠️ Behavior Changes

- **Flutter and Cordova: Swift Package Manager is required on iOS.** CocoaPods has accepted no new version since December 2, 2026. Flutter uses Swift Package Manager by default from version 3.44. On an older version, run `flutter config --enable-swift-package-manager`. On Cordova, use `cordova-ios` 8 or later.
- **`userLogin` with another user logs the first user out.** When a user is logged in and your app calls `userLogin` with another user, the SDK sends `USER_LOGGED_OUT`, then `USER_LOGGED_IN`, and clears the user attributes of the first user. Set the attributes of the new user after `userLogin`.
- **The answers given in a Screen follow the personalization consent.** The SDK no longer saves them as user attributes when the user refuses this purpose. This applies to forms, text fields, choices, surveys and quizzes.
- **iOS: the purchase result is correct when the Screen closes later.** `onDismissed` gives `PURCHASED` or `RESTORED`, also when another Screen was opened after the purchase. Before, it could give `CANCELLED`.
- **iOS: one `PRESENTATION_CLOSED` for each flow.** Closing a flow no longer sends one event for each step. Dashboards and audiences that count closed Screens can show lower numbers.
- **iOS: campaigns that SDK events trigger no longer depend on the `analytics` consent.** To stop campaigns, withdraw `campaigns`.
- **iOS: the third-party integration IDs are sent with every event**, unless the user has withdrawn `thirdPartyIntegrations`.
- **iOS: horizontal rows look as in the Console preview.** The free space of a row stays empty, so an element can move or be narrower than in 6.3.0.

References: [User identification](doc:user-identification) and [Privacy settings](doc:privacy-settings)

***

# 🍎 iOS

## ✨ Features & Improvements

- `Purchasely.setFormDelegate(_:)`, with `PLYFormDelegate`
- Text fields in Screens
- `ply_campaigns` built-in attribute
- Animated WebP (iOS 14 and later) and APNG images play in Screens, as GIFs do. A GIF used as the icon of a close or back button shows its first frame.
- The SDK downloads a Lottie animation once, then shows it from the device, also after a relaunch.
- `Purchasely.PLYAttribute.pianoVisitorId` links Purchasely with Piano Analytics. It replaces `atInternetIdClient`, which is deprecated and still works.
- "Close all" on a drawer or a popin opened over another Screen closes every Purchasely Screen.
- In a SwiftUI integration, an opaque bar at the bottom of a Screen extends to the screen edge.

## ⚠️ Action Required

- If you install the SDK with CocoaPods, move to Swift Package Manager. CocoaPods has accepted no new version since December 2, 2026, so 6.3.0 is the last version there. See [Install the iOS SDK](doc:installation-swift).
- Set the attributes of a new user after `userLogin`, not before.
- A custom Lottie bridge must accept `file://` URLs. A bridge that uses `LottieAnimationView(url:)` works as is. We recommend that you remove `animationCache: nil` from your bridge.
- A `switch` over `PLYEventProperty` or `Purchasely.PLYAttribute` without a `default` must handle the new cases `componentName` and `pianoVisitorId`.
- Replace `atInternetIdClient` with `pianoVisitorId`.

## 🐛 Fixes & Reliability

- Closing a flow opened from a Screen returns to that Screen. Before, both closed.
- Two flows open at the same time no longer affect each other: each one keeps its own steps, callbacks and result.
- A preloaded flow opens its next step without waiting, also when another flow was shown in between.
- The buttons of a Screen no longer stop responding when a Screen closes while another one loads.
- The app no longer freezes when a Screen is prepared from a background thread.
- New users match their audiences from the first launch when the SDK starts with an `appUserId`. `APP_INSTALLED` and `APP_STARTED` are sent on that launch.
- A call to `start()` with another API key or environment loads the configuration of that app, with no relaunch.
- A Screen reloads after a login action. Before, the default Screen could show.
- A campaign cap counts each display once when your app renders the Screen itself.
- Backgrounds and borders follow their component when its size changes.
- After a rotation, the option that the user selected stays selected.
- On tvOS, the user can close the alert after a purchase or a restore with the remote.

Full list of the fixes: [Purchasely-iOS 6.4.0](https://github.com/Purchasely/Purchasely-iOS/releases/tag/6.4.0)

***

# 🤖 Android

## ✨ Features & Improvements

- `Purchasely.formListener`, with `FormListener`
- Text fields in Screens
- `ply_campaigns` built-in attribute
- Keyboard navigation: on phones and tablets, a user can reach the buttons of a Screen with the Tab and arrow keys of a keyboard, and press them with Enter. A ring shows the focus on most elements.
- The SDK no longer writes the event properties to its logs.

## ⚠️ Action Required

- Set the attributes of a new user after `userLogin`, not before.

## 🐛 Fixes & Reliability

- The app no longer crashes when Google Play Billing answers the same request twice.
- During a Google Play outage, a subscriber can no longer start a second subscription by mistake: the purchase fails with an error. A restore reports an error, not "nothing to restore".
- A purchase that starts before the products are loaded now opens the Google Play sheet.
- A 403 answer from a proxy or a Wi-Fi login page no longer deletes the user identity and the pending purchases.
- A second call to `build()` no longer makes the SDK handle each Screen event twice.

Full list of the fixes: [Purchasely-Android 6.4.0](https://github.com/Purchasely/Purchasely-Android/releases/tag/6.4.0)
