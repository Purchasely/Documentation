---
title: SDK versions
---
# About this chart

The SDK Versions chart shows how the app starts of your app are distributed across Purchasely SDK versions over time, broken down by platform. It displays two stacked bar charts -- one for iOS and one for Android -- so you can see at a glance which SDK versions are in use and how adoption shifts day by day.

The chart counts **app starts**, not users. It relies on the [UI / SDK event](ui-sdk-event) called `APP_STARTED`. A user who opens the app ten times in a day counts for ten app starts. The share of app starts of a version is a close estimate of the share of users on that version, weighted by how often each user opens the app.

This is critical for planning SDK deprecation, validating feature rollouts, and ensuring your users have access to the latest screen designs and capabilities.

# How to read the chart

The page contains two separate **stacked bar charts**, displayed vertically:

| Chart                    | Description                                                                                          |
| ------------------------ | ---------------------------------------------------------------------------------------------------- |
| **iOS SDK versions**     | Distribution of the iOS app starts across Purchasely SDK versions. Labeled "SDK" in the top-left corner. |
| **Android SDK versions** | Same format, for the Android app starts.                                                             |

In each chart:

* The **X-axis** represents time (dates).
* The **Y-axis** represents the number of app starts.
* Each **color** in the stacked bar corresponds to a specific SDK version (e.g., 5.0.1, 5.0.2, 5.1.0, 5.1.4). The legend at the bottom maps colors to version numbers.
* The **height of each colored segment** shows how many app starts came from that SDK version in the period.
* The **total height of each bar** represents the total number of app starts on that platform in the period.
* A version gets its own color when it reaches 3% of the app starts of at least one period. The newest version always gets its own color. At most eight versions are shown, and the others are grouped under **Other**.

A version that shrinks over time indicates users are updating their app. iOS and Android versions are numbered separately, which is why each platform has its own chart. A version that appears suddenly means a new app release is rolling out.

<br />

# Common use cases

* **Plan SDK version deprecation** -- Monitor the share of app starts still coming from older SDK versions. When a legacy version drops below a meaningful threshold, you can safely deprecate it and simplify your codebase.
* **Validate an app release rollout** -- After shipping a new app version with an updated SDK, watch the new SDK version appear and grow in the chart. If adoption stalls, investigate whether the rollout is paused or users are not updating.
* **Ensure latest features compatibility** -- Use the chart to estimate what share of your users have access to the latest features released in the SDK.
* **Measure app update campaign effectiveness** -- If you run in-app prompts, push notifications, or other campaigns encouraging users to update, compare the version distribution before and after the campaign to quantify its impact.
* **Detect platform-specific adoption gaps** -- Compare iOS and Android charts side by side. One platform may lag behind due to slower store review, staged rollouts, or different user behavior. This helps you decide whether to delay a feature that depends on a newer SDK version.

# Frequently asked questions

## Why do I see SDK versions I don't recognize?

The chart shows the exact SDK version string reported by the Purchasely SDK embedded in your app. If you see unexpected versions, check which Purchasely SDK version was bundled with each of your app releases. A mapping between your app version and the Purchasely SDK version is not maintained by Purchasely -- you need to track this in your own release notes or dependency files.

[SDK changelog](https://docs.purchasely.com/changelog)

## Why are some users still on very old SDK versions?

Users who have not updated your app will continue running the SDK version that was bundled with the version they installed. Some users disable automatic updates or remain on older OS versions that prevent them from updating. This is normal and is exactly why this chart exists -- it helps you quantify how many users are affected.

## Can users on older SDK versions see my new paywalls?

It depends on the SDK version. Screen Composer screens require SDK 5.0.0 or later. Users on older versions see the Screen set in **Fallback screen for SDK versions below 5**, in the settings of the Screen. If this field is empty, they see the default paywall of the app. To give a simpler Screen to a specific range of SDK versions, use an audience on the **SDK version**. Refer to [Paywall fallbacks](paywall-fallbacks).

## Why does the total fluctuate between days?

The chart reflects the number of app starts reported by the SDK. Variations are normal and reflect natural fluctuations in app usage. Weekends, holidays, and seasonality all affect the number of app starts.

## Does the chart count users?

No. It counts app starts. A user who opens the app several times in a period is counted each time. To count users, refer to [Active users and app sessions](active-users-and-app-sessions).

## Why is a version grouped under "Other"?

A version is shown on its own when it reaches 3% of the app starts of at least one period, and at most eight versions are shown. The newest version is always shown, so a rollout is visible from its first day. All the other versions are added into **Other**.
