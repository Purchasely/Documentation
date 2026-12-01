---
title: Campaign configuration
excerpt: >-
  Learn how to configure a Campaign: choose its Success KPI, define the
  audience, set triggers and placements, schedule start/end dates, tune capping
  parameters, select a Screen or run an A/B test, and manage campaign priority.
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
This page walks you through every parameter available when creating or editing a [Campaign](campaigns).

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-overview.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-overview.png" className="border" />

<br />

The form has seven sections: **1 · Brief**, **2 · Success KPI**, **3 · Scheduling**, **4 · Who**, **5 · Where or when**, **6 · What** and **7 · Advanced parameters** (only with an A/B test). A panel beside the form (below it on a narrow window) sums up the configuration: traffic split, measurement and lifecycle.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-summary.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-summary.png" className="border" />

# Name and ID

Set the name and ID of your campaign. Both are used to track performance within Purchasely.

💡 Adding a **category** lets you better organize the list of campaigns.

The section **1 · Brief** also lets you write down the objective of the campaign, a quick description, your assumptions, the expected learnings and the expected impact. These fields are optional. They keep the reason for the campaign next to its results.

# Success KPI

In the section **2 · Success KPI**, choose the metric that tells whether this campaign works:

| Success KPI               | What it measures                                                              |
| :------------------------ | :---------------------------------------------------------------------------- |
| No KPI                    | Nothing: the campaign only reports its views and the built-in KPIs.           |
| Conversion to Offer Price | Users who start a free trial, an intro offer, a promotional offer or a promo code. |
| Conversion to Full Price  | Users who pay the regular price.                                              |
| One-Time Purchase         | Purchases of consumables and non-consumables.                                 |
| Total Revenue             | Revenue generated.                                                            |
| ARPU                      | Revenue divided by the number of unique viewers.                              |
| ARPPU                     | Revenue divided by the number of paying users.                                |
| Custom event              | One of your [Custom Events](custom-events): select the event in a second field. Requires the **Extended Targeting** add-on. |

A draft can leave the Success KPI empty.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-success-kpi.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-success-kpi.png" className="border" />

## Attribution window

The attribution window says how long after the user saw the campaign a KPI event (a purchase or a Custom Event) still counts for the campaign.

| Attribution window         | The KPI event counts when                                                      |
| :------------------------- | :----------------------------------------------------------------------------- |
| Direct only                | it happens right after a Screen of the campaign                                |
| D+1, D+3, D+7, D+30, D+90  | it happens within 1, 3, 7, 30 or 90 days after the user last saw the campaign  |

_Example: with D+7, a user sees the Screen of the campaign on Monday, closes it, and subscribes on Thursday from another Screen. The purchase counts for the campaign. With Direct only, it does not._

Choose the window before you start the campaign: it cannot be changed once the campaign runs.

> 📘 The attribution window applies to campaigns without A/B test
>
> With an A/B test, the form shows no attribution window. The variants are compared with each other over the same period: a purchase or a Custom Event counts for the variant of the user as long as the test runs.

> ⚠️ **SDK versions**
>
> * A window of 1 day or more, and a Custom Event as Success KPI, are measured on SDK 6.3.1 and later.
> * On earlier SDK versions, every user still gets the campaign, but only the purchases made right after its Screen are counted, whatever the window. A Custom Event is not counted.
>
> The form tells you when a Success KPI is measured on SDK 6.3 or later only, with the share of your app starts on these versions.

# WHO — Audience

Choose the [Audience](audiences) you would like to target with this campaign.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-who.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-who.png" className="border" />

In the section **4 · Who**, select an existing Audience, or combine user attributes directly in the campaign. With no condition, the campaign targets everyone.

Rules written in the campaign apply to this campaign only. Click **Save as a rule-based audience** if you plan to reuse them in another campaign.

# WHEN — Trigger, scheduling and capping

The **WHEN** section controls trigger-based delivery. It determines **when** the campaign fires in response to an event, and how often a user can see it.

In the form, the section **5 · Where or when** asks you to choose the trigger of the campaign:

* **Placement display**: the campaign runs when the app displays one of the selected Placements. No capping. See [WHERE — Placements](#where--placements).
* **Event**: the campaign runs when a built-in or custom event is tracked. Capping applies.

The start and end dates are in the section **3 · Scheduling**.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-trigger-event.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-trigger-event.png" className="border" />

## Trigger

With the **Event** trigger, a campaign can start when the `APP_STARTED` event is triggered. This event occurs:

* When the app is launched for the first time.
* After the app is restarted following termination by the operating system (typically due to prolonged inactivity).
* When the user manually relaunches the app.

> ℹ️ Custom Events as triggers (SDK 6.2.0 and later)
>
> From SDK 6.2.0 on iOS, Android, React Native, Flutter and Cordova, you can also select one of your [Custom Events](custom-events) as the trigger, with optional conditions on its properties. The same dates, capping and consent rules apply. With an older SDK, `APP_STARTED` is the only trigger.
>
> Custom Events are part of the **Extended Targeting** add-on. If it is not enabled on your account, click **Request access** in the **Custom Events** section of the Console.

## Scheduling (start & end date)

Define the campaign's activation and expiration times to automate promotional events (e.g. Black Friday sales) without requiring manual intervention in the Console.

All times are expressed in **UTC/GMT**.

## Frequency cap

Control how often the campaign is displayed to prevent overexposure and user fatigue. The frequency cap can be configured in two ways:

**Session-based** — Limits campaign display based on app session count.

_Example: If set to trigger every 3 sessions, the campaign will appear at most once every 3 app launches._

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-frequency-cap-session.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-frequency-cap-session.png" className="border" />

Note: the SDK generates a new session after 30 minutes of inactivity.

**Period-based** — Enforces a minimum time gap between consecutive displays.

_Example: If set to a 2-day interval, the campaign will not be shown again until at least 48 hours have passed since the last display._

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-frequency-cap-period.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-frequency-cap-period.png" className="border" />

## Impression cap

Restricts the total number of times a user can see the campaign throughout its entire duration.

_Example: If set to 3, the campaign will not be displayed to a user after they have seen it three times, regardless of trigger or frequency cap settings._

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-impression-cap.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-impression-cap.png" className="border" />

## Exposure window

Defines the maximum time a user remains eligible to see the campaign after their first exposure. This is particularly useful for creating limited-time offers that expire after a defined period.

It can be combined with a [countdown](countdown) component integrated into the Campaign Screen to reinforce urgency.

_Example: If set to 24 hours, the campaign will only be available to a user for 24 hours after their first exposure, even if the overall campaign period is longer._

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-exposure-window.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-exposure-window.png" className="border" />

> ⚠️ **Capping applies to trigger-based delivery only**
>
> Frequency cap, impression cap, and exposure window are enforced only when the campaign is delivered through a trigger (`APP_STARTED` or a Custom Event). They do **not** apply when the campaign is delivered through a Placement.

All the above parameters can be combined to create highly customized campaign behaviors, allowing precise control over timing, frequency, exposure limits, and user experience.

# WHERE — Placements

The **WHERE** section lets you associate the campaign with one or more [Placements](displaying-screens-placements).

When a Placement is called by your app, the SDK evaluates every campaign targeting that Placement. If the current user matches the campaign's audience, the campaign's screen is displayed instead of the Placement's default rules.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-where-or-when.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-where-or-when.png" className="border" />

<br />

## Why use Placements in a Campaign?

**Schedule content on Placements ahead of time.** Assign start and end dates to the campaign and associate it with your Placements. The screen will appear automatically during the scheduled window and disappear when the campaign ends — perfect for Black Friday, seasonal promotions, or any commercial operation with known dates.

**Centralize display ordering across Placements.** Without campaigns, each Placement maintains its own ordered list of audience / screen rules. If you need the same priority order across several Placements, you must manually reorder every list. By moving those rules into campaigns, you define the priority **once** and it applies everywhere the campaign is associated.

## How Placement-based campaigns interact with Placement rules

When a Placement is called, the SDK resolves which screen to show in the following order:

1. **Campaign rules first.** All active campaigns targeting that Placement are evaluated in campaign priority order. The first campaign whose audience matches the current user wins.
2. **Placement-local rules second.** If no campaign matches, the Placement falls back to its own locally-defined audience / screen rules (the existing behavior).

In other words, campaigns associated with a Placement **override** the Placement's own rules for the audiences they target.

# WHAT — Screen or A/B test

In this section you select the Screen or the Flow to be displayed, or configure an A/B test.

The Screen does not need to be a paywall — it can also be an onboarding screen, a user survey, or any other type of Purchasely Screen.

When the campaign has several Placements or several events, choose **Same content for all**, or **Specific per placement** / **Specific per event** to show a different content on each of them.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-form-what.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-form-what.png" className="border" />

## Run an A/B test on the campaign

Switch on **Run an A/B test on this campaign** to compare a control with one or more variants. The Success KPI of the campaign decides the winner.

* Off: a plain campaign. Everyone in the Audience gets the same experience, with no comparison.
* On: you set a control and variants, their weights and what each of them shows: a Screen, a Flow, nothing, or the default experience.

The A/B test can be an **In-App experience** test (a Screen or a Flow per variant) or an **In-App pricing** test (a set of offerings per variant).

The switch can only be changed while the campaign is a draft. The variants, the randomization and the exclusions are described in [Configuring an A/B test](ab-test-configuration#create-an-ab-test-from-a-campaign).

Once you are done with your setup, click **Start campaign** (**Start A/B test** when the A/B test is on) to activate the campaign, or **Save as draft** to come back to it later.

The results of the A/B test are in the **KPIs** tab of the campaign: see [Identifying your A/B test winner](ab-test-results). The results of legacy A/B tests stay in the [A/B test section of the Console](https://console.purchasely.io/ab-tests).

## What can be changed after a campaign is started?

Once a campaign has been started, you can still adjust the capping parameters (**start/end date & time**, **frequency cap**, **impression cap**, **exposure window**) and the associated **Placements**, but you **cannot change** the campaign's **name**, **ID**, **Audience**, or **Screen**.

The **attribution window** is also frozen as soon as the campaign starts: changing it while the campaign runs would mix results measured with two different windows.

When the campaign runs an A/B test, the **Success KPI**, the **Audience**, the **Placements or events** and the **variants** are frozen until the test ends. You can still edit the brief and the end date.

A stopped campaign cannot run again. Its numbers stay available in its **KPIs** tab.

# Campaign prioritization

Active campaigns can be prioritized. This allows you to define which campaign a user should be exposed to when they are eligible for several campaigns at the same time.

If a campaign is currently capped for a user, the SDK automatically moves to the next eligible campaign in priority order.

You can reorder campaigns by drag-and-dropping them in the desired order. Campaigns higher in the list have a higher priority.

> ❗️ TODO Nico
>
> Image to insert here: `campaigns-list-priority.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaigns-list-priority.png" className="border" />

# Holdout

The holdout is the share of your users that no campaign reaches. It lets you measure what all your campaigns bring together. It is a setting of the app, not of a campaign, and its default value is 5 %: see [Set the holdout of your app](measuring-experiment-impact#set-the-holdout-of-your-app).

# Following campaign results

The Campaigns feature allows you to follow monetization KPIs for each campaign you create.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-kpis-tab.png` (no capture from production yet: needs a running campaign created with the new form)

<Image align="center" border={true} src="TODO-NICO-UPLOAD/campaign-kpis-tab.png" className="border" />

The KPIs include the number of Screens displayed, Unique Viewers, Conversions, and Aggregated Revenue. Here is how each one is computed.

The **KPIs** tab of a campaign also shows its **Success KPI**, day by day and by Placement or event. Without A/B test, the Success KPI counts the events that fall in the [attribution window](#attribution-window) of the campaign.

> 📘 No control group without an A/B test
>
> Without an A/B test, these numbers show what happened while the campaign ran, not what it caused. To measure the impact of a campaign, run an A/B test with a **NONE** or a **Default experience** control. See [Configuring an A/B test](ab-test-configuration#create-an-ab-test-from-a-campaign).

## Screens displayed

This KPI counts the total screens displayed for a given campaign. It leverages the [UI / SDK event](ui-sdk-events-list) `PRESENTATION_VIEWED` and counts the **total number of events** carrying a `campaign_id` property matching the campaign.

Each occurrence of the event is counted — a same user seeing several screens associated with the campaign or seeing the same screen several times is counted multiple times.

## Unique Viewers

This KPI counts the total unique viewers for a given campaign. It leverages `PRESENTATION_VIEWED` and counts the **total number of unique users** who generated an event with the matching `campaign_id`.

A same user viewing several screens or the same screen several times is counted only once.

## Conversions to Offer

Counts the **total number of unique users who converted to an Offer price** through a screen associated with the campaign.

**`#CONVERSIONS_TO_OFFER`** = events meeting the following conditions:

```sql
offer_type IN ('FREE_TRIAL', 'INTRO_OFFER', 'PROMO_CODE', 'PROMOTIONAL_OFFER')
AND event_type IN (
  'SUBSCRIPTION_STARTED',
  'SUBSCRIPTION_REACTIVATED',
  'SUBSCRIPTION_UPGRADED',
  'SUBSCRIPTION_DOWNGRADED',
  'SUBSCRIPTION_CROSSGRADED'
)
```

A same user triggering several conversion events is counted only once.

Conversion Rate to Offer = `#CONVERSIONS_TO_OFFER` / `#UNIQUE_VIEWERS`

## Conversions to Regular

Counts the **total number of unique users who converted to a Regular price** through a screen associated with the campaign.

**`#CONVERSIONS_TO_REGULAR`** = events meeting the following conditions:

```sql
offer_type = 'NONE'
AND event_type IN (
  'TRIAL_CONVERTED',
  'INTRO_OFFER_CONVERTED',
  'PROMOTIONAL_OFFER_CONVERTED',
  'PROMO_CODE_CONVERTED',
  'SUBSCRIPTION_STARTED',
  'SUBSCRIPTION_REACTIVATED',
  'SUBSCRIPTION_UPGRADED',
  'SUBSCRIPTION_DOWNGRADED',
  'SUBSCRIPTION_CROSSGRADED'
)
```

A same user triggering several conversion events is counted only once.

Conversion Rate to Regular = `#CONVERSIONS_TO_REGULAR` / `#UNIQUE_VIEWERS`

## Conversions to OTP

Counts the **total number of unique users who purchased a One-Time Purchase** (consumable or non-consumable) through a screen associated with the campaign. It leverages the event `TRANSACTION_PROCESSED` with `purchase_type` = `CONSUMABLE` or `NON_CONSUMABLE` and the matching `campaign_id`.

A same user triggering several conversion events is counted only once.

Conversion Rate to OTP = `#CONVERSIONS_TO_OTP` / `#UNIQUE_VIEWERS`

## Aggregated revenue

Revenue is aggregated depending on the Plan type (`SUBSCRIPTION` or `OTP`) and, for subscriptions, depending on the type of price paid (`OFFER` or `REGULAR`).

It leverages `TRANSACTION_PROCESSED` events carrying a matching `campaign_id` and groups them by `purchase_type` and `offer_type`:

* **`AGGREGATED_REVENUE_OFFER`** = SUM of `amount_in_xxx` for all `TRANSACTION_PROCESSED` events with `purchase_type` = `RENEWING_SUBSCRIPTION` or `NON_RENEWING_SUBSCRIPTION` and `offer_type` ≠ `NONE`.
* **`AGGREGATED_REVENUE_REGULAR`** = SUM of `amount_in_xxx` for all `TRANSACTION_PROCESSED` events with `purchase_type` = `RENEWING_SUBSCRIPTION` or `NON_RENEWING_SUBSCRIPTION` and `offer_type` = `NONE`.
* **`AGGREGATED_REVENUE_OTP`** = SUM of `amount_in_xxx` for all `TRANSACTION_PROCESSED` events with `purchase_type` = `CONSUMABLE` or `NON_CONSUMABLE`.

For auto-renewing subscriptions, revenue includes both the initial transaction and all subsequent renewals until the actual termination of the subscription.
