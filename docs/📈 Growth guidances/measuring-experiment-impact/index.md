---
title: Measuring the Impact of In-App Experiences
excerpt: >-
  A practical guide for product and growth teams on how to measure leading KPIs
  in the Console, export exposure data to your analytics stack, and prove
  business impact on lagging KPIs.
deprecated: false
hidden: false
metadata:
  title: Measuring Experiment Impact | Purchasely
  description: >-
    Learn how Purchasely helps you measure leading KPIs directly in the Console
    and export experiment exposure data to your analytics stack for full
    business impact analysis.
  robots: index
next:
  description: ''
---
# Measuring the Impact of In-App Experiences

This guide explains how product and growth teams can leverage Purchasely to run experiments on native in-app experiences, measure their direct performance, and prove their business impact over time.

It covers the full measurement framework: what you can track natively in the Purchasely Console (leading KPIs), what requires analysis in your own data stack (lagging KPIs), and the mechanisms Purchasely provides to bridge the two.

***

# What Purchasely enables you to do

Purchasely is an in-app experience platform that empowers product and growth teams to design, deploy, and optimize native in-app experiences without requiring app releases or developer involvement.

At its core, Purchasely provides three interconnected capabilities.

## No-Code Screen and Flow Composer

The [Screen Composer](screen-composer) is a visual editor that lets you build fully native screens rendered by the Purchasely SDK. These screens are not webviews — they are native components that adapt to the device, support dark mode, localization, and match your brand guidelines.

Beyond single screens, the [Flow Composer](flows) lets you chain sequences of screens into multi-step user journeys (onboarding quizzes, progressive profiling, feature tours) with branching logic based on user responses.

## Audience Targeting and Personalization

[Audiences](audiences) are user segments letting you to target users with specific In-App Experiences. There are 2 types of Audiences:

1. **Rule-based Audiences** are defined by combining user attributes (built-in or custom) with boolean operators. 
2. **Custom Audiences** are lists of users that can be synchronized from your Data Platform or CRM platform through an API.

Once defined, Audiences can be mapped to specific Screens or Flows within a <Glossary>Placement</Glossary>, enabling hyper-personalization of the In-App Experience.

A returning user who completed onboarding sees a different experience than a first-time visitor — all configured from the Console with no code change.

## A/B Testing and Experimentation

Every [Campaign](campaigns) supports [A/B testing](ab-tests) natively, on its Placements or on its trigger event. You can test different Screens, different Flows, or an experience against no experience at all.

Purchasely uses a deterministic bucketing algorithm based on a hash of the campaign and of the user ID, ensuring consistent variant assignment across sessions and an independent draw for each test. The platform computes, for each variant, its probability to beat the control (95 % threshold) and displays results directly in the Console.

> 📘 Key concept: Placements
>
> A <Glossary>Placement</Glossary> represents a specific location in your user journey (Onboarding, Settings, Home, Feature Discovery, etc.). It is the bridge between your app code and the Purchasely Console. Once a Placement is integrated, the experience it delivers can be changed, A/B tested, and personalized — all from the Console, without any app update.
>
> [Learn more about Placements](displaying-screens-placements)

***

# What you can measure directly in the Purchasely Console

Purchasely captures a rich set of [UI/SDK events](ui-sdk-events-list) and Custom Events that power the analytics dashboards in the Console. These are your **leading KPIs**: direct, immediate, and actionable metrics measured at the level of each experience or experiment.

## Experience-Level Metrics

| Category   | KPI                 | How it works                                                                                     |
| :--------- | :------------------ | :----------------------------------------------------------------------------------------------- |
| Reach      | **Impressions**     | Count of `PRESENTATION_VIEWED` events fired each time a Screen is displayed to a user            |
| Reach      | **Unique Viewers**  | Deduplicated count of distinct users who saw the experience                                      |
| Engagement | **CTA Click Rate**  | Percentage of viewers who tapped the primary call-to-action button                               |
| Engagement | **Dismiss Rate**    | Percentage of users who closed the experience without engaging                                   |
| Conversion | **Conversion Rate** | Percentage of users who completed the target action, measured via Custom Events                  |
| Conversion | **A/B Test Uplift** | Performance delta between each variant and the control on the Success KPI, with statistical significance |
| Revenue    | **Revenue, ARPU, ARPPU** | Revenue of the in-app purchases processed by Purchasely, for each campaign and each A/B test variant |

## Flow Analytics

For multi-step journeys built with the Flow Composer, the Console provides a dedicated [Sankey diagram dashboard](flow-analysis). This visualization maps the entire user journey from entry to exit, showing:

* Completion rates at each step
* Drop-off points between screens
* The paths users actually follow versus the paths you designed
* A conversion KPI measuring the percentage of users who reach the desired outcome of the flow

<Image align="center" src="https://files.readme.io/25ffabf6b79c4016567cba256de1343610ea780f04dcf6e0cf10379329f5b519-flows.gif" />

## A/B Test Results Dashboard

When a campaign runs an A/B test, its **KPIs** tab displays a dedicated [results view](ab-test-results) comparing variants side by side. For each variant, you see:

* Exposed users (or assigned users, when the control is the default experience)
* The Success KPI of the campaign: a conversion, a Custom Event, one-time purchases, revenue, ARPU or ARPPU
* The probability to beat the control, for every variant
* A verdict: the winning variant, once it stays above 95 % for 7 days in a row

## Campaigns on SDK versions before 6.3

A campaign without A/B test runs on every SDK version.

An A/B test runs on SDK versions before 6.3 in these cases:

* Every arm shows a Screen or a Flow.
* The Success KPI is a purchase KPI: Revenue, ARPU, ARPPU, conversion to intro, conversion to regular, or one-time purchase. A test with no Success KPI also qualifies.

Otherwise, the test runs on SDK 6.3 or later only. Users on earlier versions are left out of the test. They get what they get without the campaign. The Console shows a warning in the campaign form.

A test is limited to SDK 6.3 or later in these cases:

* An arm shows nothing (**None**).
* An arm shows the default experience (**Default**).
* The Success KPI is not a purchase, for example a Custom Event.

On SDK versions before 6.3, the Screen view counts as the exposure. Only the purchases made right after the Screen count for the test. The totals of these users are understated. All variants are affected the same way. The results show the share of exposed users on earlier SDK versions.

Amazon Appstore and Huawei AppGallery purchases are not attributed to a test arm on SDK versions before 6.3.

Exclusions and randomization groups apply on every SDK version. A holdout applies on SDK 6.3 or later only.

The default attribution window of a new campaign without A/B test depends on your SDK versions:

* **D+7**: each platform with app starts has 50 % or more of its starts on SDK 6.3.1 or later. Purchasely checks the last 28 days.
* **Direct only**: in all other cases.

You can change the window in the campaign form.

## Custom Events as Conversion Metrics

Custom Events are events fired by your app in response to user actions that matter to your business. Examples include `ARTICLE_SHARED`, `FEATURE_ACTIVATED`, `PROFILE_COMPLETED`, `NEWSLETTER_SUBSCRIBED`, or any action you define.

These events serve two purposes in Purchasely:

1. **Triggering events** — to launch an experience at the right moment in the user journey
2. **Conversion events** — to measure whether the experience achieved its goal

> 📘 What the Console shows you
>
> All leading KPIs are displayed natively in the Purchasely Console. You do not need any external tool to track impressions, click-through rates, funnel completion, A/B test uplift, or Custom Event conversions. This is the operational dashboard your team uses day to day to iterate on experiments.

***

# What the Console does not measure: lagging KPIs

Lagging KPIs are business-outcome metrics that reflect the cumulative impact of your experiments over weeks or months. They are the indicators you report to your management to prove the ROI of your in-app experience program.

Some lagging KPIs can be inferred from SDK events: **retention** (D7, D14, D30) and **session frequency** can be derived from `APP_STARTED` events that Purchasely already captures.

**Revenue from in-app purchases** is measured by Purchasely: the Console shows revenue, ARPU and ARPPU for each campaign and each A/B test variant. However, long-term metrics such as LTV, and revenue that does not go through in-app purchases (advertising, e-commerce, average order value), require data that lives in your own systems (payment processors, backend databases, data warehouse).

> ⚠️ Important distinction
>
> Purchasely does not replace your analytics stack. It complements it by providing the experimentation layer (which users saw what, in which variant) and the leading KPI measurement. The lagging KPI analysis happens in your own data platform, using the exposure data that Purchasely provides.

## How to measure lagging KPIs: the Global Holdout Group

The industry-standard method to prove the incremental impact of an in-app experience program on lagging KPIs is the **Global Holdout Group** (also called a Global Control Group).

The principle is straightforward:

1. **Reserve 5-10% of your user base** that will never be exposed to any Purchasely experience
2. **Expose the remaining 90-95%** normally to campaigns and experiments
3. **Compare lagging KPIs** (retention, engagement, conversions, revenue) between the two populations over time
4. **The statistically significant difference** is the proof of incremental impact

This is the same methodology used by Braze, CleverTap, and Airship to demonstrate the business value of their engagement programs.

Purchasely supports this natively. The holdout is a setting of your app, not an Audience.

### Set the holdout of your app

1. In the Purchasely Console, open the **Settings** of your app.
2. In the **General** tab, go to the **Campaigns** section.
3. Set **Holdout (%)**: the share of your users that no campaign reaches, between 0 and 100. The default value is 5 %.
4. Save your changes.

> ❗️ TODO Nico
>
> Image to insert here: `app-settings-holdout.png`

<Image align="center" border={true} src="TODO-NICO-UPLOAD/app-settings-holdout.png" className="border" />

How it works:

* The users of the holdout get no campaign and enter no A/B test. On a Placement, they get what the Placement shows without campaigns: its Audience rules and its default Screen.
* A user is drawn once and keeps their state, in or out of the holdout. When you change the percentage, the new value applies to the users drawn after the change.
* The state is kept on the device. It is drawn again after the user logs out or reinstalls the app.
* The holdout applies to SDK 6.3 and later. Users on earlier SDK versions are never in the holdout.

> 🚧 The comparison is not in the Console yet
>
> Purchasely records who is in the holdout on every event and every purchase, but the Console does not show the comparison between the holdout and the other users yet. A dedicated view of what your campaigns bring will come later. Set your holdout now: the comparison will then cover the whole period.
>
> The holdout measures all your campaigns together. To measure one campaign, run an A/B test on it with a **NONE** or a **Default experience** control.

> 📘 Recommended duration
>
> Run the holdout comparison for a minimum of 3 months to gather sufficient data for statistically significant results.

***

# How to get Purchasely data into your analytics stack

For lagging KPI analysis, your data team needs to know which users were exposed to which experiments and variants. Purchasely provides three complementary mechanisms to export this data.

## Experiment Exposure Events

The Purchasely SDK emits two standardized events following the existing naming convention (`ENTITY_PAST_PARTICIPLE`):

| Event                 | Description                                                                                                                                                                                                                                                          |
| :-------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `EXPERIMENT_ASSIGNED` | Fired when a user enters an A/B test and gets a variant, control included. This is the **assignment** event. It carries `experiment_id` and `experiment_variant_id`, with the `placement_id` or the triggering event of the campaign. This event enables **intent-to-treat analysis**. *(>= SDK v6.3)* |
| `EXPERIMENT_EXPOSED`  | Fired when the user reaches their variant: the SDK shows its Screen, or the variant shows nothing. Same payload as `EXPERIMENT_ASSIGNED`. This event enables **per-protocol analysis** and is the basis for exposure-based segmentation. *(>= SDK v6.3)*                                                |

These two events serve different analytical purposes:

* **EXPERIMENT_ASSIGNED** captures the moment of randomization. Use it when you want to analyze all users who were _intended_ to see an experience, regardless of whether they actually saw it. This avoids selection bias.
* **EXPERIMENT_EXPOSED** captures actual exposure. Use it when you want to analyze only users who were _actually exposed_ to the experience.

## Data Export Channels

These events (along with all [UI/SDK events](ui-sdk-events-list) and Custom Events) can reach your data platform through four channels:

### 1. UI / SDK event listener

This [Event Listener / delegate](ui-sdk-events#how-to-leverage-them-by-implementing-an-event-delegate-inside-the-app) lets you intercept UI / SDK events when their are emitted by the SDK and to forward them directly from the app to your desired analytics / CRM platform.

### 2. Server-side Webhooks

All SDK events and Custom Events are forwarded in real time via the Purchasely [webhook infrastructure](server-events). Your backend receives a JSON payload for each event, which can be ingested directly into your data warehouse (BigQuery, Snowflake, Redshift).

### 3. Native Integrations

Purchasely has built-in [integrations](integrations) with Amplitude, Mixpanel, Segment, Braze, and other platforms. Events are pushed directly to these tools, enriched with experiment assignment attributes, so your analysts can segment and analyze without additional pipeline work.

### 4. User Properties

Persistent attributes are maintained on each user profile (active experiment assignments, variant IDs). These properties are synced to your CRM and analytics tools via the same integration channels, enabling cohort-based analysis at any time.

> 📘 Practical example
>
> A news app runs an A/B test on its Article Discovery screen. Variant A shows editorial picks; Variant B shows personalized recommendations.
>
> **In the Purchasely Console:** the team measures impressions, CTR, and `ARTICLE_READ` (Custom Event) directly — these are leading KPIs.
>
> **In Amplitude:** the `EXPERIMENT_ASSIGNED` and `EXPERIMENT_EXPOSED` events flow via the native integration. The data team segments users by variant and compares D30 retention and articles-per-session to measure downstream business impact — these are lagging KPIs.

***

# What Purchasely does not do

Transparency about boundaries is essential. Here is what falls outside the scope of the Purchasely platform:

* **Revenue attribution outside in-app purchases** — Purchasely measures the revenue of the in-app purchases it processes (revenue, ARPU and ARPPU for each campaign and each A/B test variant). It does not have access to your other transaction data (unless you send purchase events as Custom Events). LTV, AOV and revenue from other sources must be computed in your own analytics stack by joining exposure data with your payment data.

* **Full analytics replacement** — Purchasely is not a general-purpose analytics platform. It does not replace Amplitude, Mixpanel, or your data warehouse. It provides the experimentation and in-app experience layer that feeds into your existing analytics infrastructure.

* **Web or cross-platform tracking** — Purchasely operates within the mobile app via its SDK. Web sessions, desktop behavior, or cross-device journeys are not tracked by the platform.

* **Lagging KPI dashboards** — While the Console displays leading KPIs natively, lagging KPI analysis (retention cohorts, LTV curves, revenue impact) is performed in your own tools using the exposure data Purchasely exports.

* **Push notifications or email** — Purchasely focuses on native in-app experiences. It does not send push notifications, emails, or SMS. However, it integrates with CRM platforms (Braze, Airship, Customer.io) that handle those channels, and exposure data can trigger downstream messaging campaigns.

***

# Summary: the measurement framework

| What                                                            | Where                    | How                                         |
| :-------------------------------------------------------------- | :----------------------- | :------------------------------------------ |
| Leading KPIs (impressions, CTR, funnel, conversion, A/B uplift) | **Purchasely Console**   | Native SDK events + Custom Events           |
| Retention & session frequency                                   | **Console + your stack** | `APP_STARTED` events (natively available)   |
| Revenue of in-app purchases (revenue, ARPU, ARPPU)              | **Purchasely Console**   | Purchases processed by Purchasely, per campaign and per variant |
| Other revenue KPIs (LTV, AOV, revenue outside in-app purchases) | **Your analytics stack** | Join exposure events with your payment data |
| Incremental business impact                                     | **Purchasely Console** (to come) | Global Holdout Group: set it now, the comparison view will come later |

Purchasely gives you the full experimentation toolkit for native in-app experiences: a no-code composer, audience targeting, A/B testing with statistical significance, and real-time leading KPI dashboards. For lagging KPIs, we provide the plumbing: standardized exposure events, webhooks, and native integrations that let your data team prove the business impact in their own tools.

You get the speed of a no-code platform with the measurement rigor of a data-driven organization.

<br />
