---
title: Running A/B tests
excerpt: >-
  This section provides an overview on the A/B test feature, details on how it
  works and general advices to run them
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: Follow the guide to configure your first A/B test!
  pages:
    - type: basic
      slug: ab-test-configuration
      title: Configuring an A/B test
---
<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#experiments"
  title="How an A/B test works"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

# What is an A/B test?

A/B tests are a powerful tool to help you run growth experiments on your Screens and Paywalls.

It is a method used to compare several versions of an experience to determine which one performs better in achieving a specific goal.

It involves a control and one or more variants. The control is the reference: the existing Screen, or no Screen at all. Each variant is a modified version: another Screen, another Flow, or nothing.

Users are randomly assigned to the control or to one of the variants, and their interactions are measured to see which version yields better results.

# What's new with SDK v6.3?

From SDK 6.3, an A/B test starts from a [Campaign](campaigns). You create the campaign, then you switch on **Run an A/B test on this campaign**. The campaign brings its Audience, its Placements or its trigger event, its dates and its Success KPI. The A/B test adds a control and one or more variants.

See [Configuring an A/B test](ab-test-configuration) for the steps.

> 🚧 Legacy A/B tests are deprecated
>
> The A/B tests created from the **A/B Tests** section of the Console are deprecated. Those that run keep running, and their results stay available in that section. This documentation describes the A/B tests started from a campaign.

## What you can now measure

* **Purchases made later.** The SDK remembers the variant of each user and sends it with every purchase. A purchase counts for the variant even when the user buys days later, from another Screen.
* **KPIs beyond in-app purchases.** Choose a [Custom Event](custom-events) as the Success KPI of the test: an article read, a workout completed, a profile filled. Custom Events are part of the **Extended Targeting** add-on.
* **The value of showing nothing.** A variant can show no Screen, and the control can be the default experience: what users get without the campaign. You measure whether an experience is worth showing at all.
* **Tests wherever the campaign runs.** On its Placements, when the app starts, or when your app sends a Custom Event.
* **Assignment and exposure, separately.** `EXPERIMENT_ASSIGNED` tells you who entered the test, `EXPERIMENT_EXPOSED` who reached their variant.
* **Significance for every variant, and for revenue.** Each variant gets its probability to beat the control, whatever the number of variants. It is computed for conversions, Custom Events, one-time purchases, revenue, ARPU and ARPPU.

## How users are split

* **One independent draw per test.** A user who is in variant A of a test has the same chance to be in A or in B of the next one.
* **Randomization groups.** Give the same group to several tests when the same users must be on the same side in all of them, for example a price test and its paywall test.
* **A user keeps their variant** for the whole test, on every Placement and event of the campaign.
* **`ply_ab_test_user_id` still works**, to keep one variant before and after sign-in.

Details in [How does randomization work with multiple A/B tests?](#how-does-randomization-work-with-multiple-ab-tests)

## Who enters a test

* **Exclude the users of other tests.** For each test, select the A/B tests that are not compatible with it, running or finished. A user who took part in one of them does not enter the new test and gets what they would get without it. The exclusion works both ways.
* **Holdout.** Keep a share of your users out of every campaign, to measure the overall impact of your campaigns. It is a setting of your app, 5 % by default: see [Set the holdout of your app](measuring-experiment-impact#set-the-holdout-of-your-app).

> 🚧 The history of a user is kept on the device
>
> The SDK keeps the list of the A/B tests of a user on the device. This list is erased when the user logs out, and when the app is reinstalled. After that, the user can enter a test that excludes one they took part in before.

## Which SDK versions take part

| Your A/B test                                                                            | SDK 6.3 and later | Earlier SDK versions                                                                |
| :--------------------------------------------------------------------------------------- | :---------------- | :---------------------------------------------------------------------------------- |
| Every variant shows a Screen or a Flow, and the Success KPI is a purchase KPI            | Full measurement  | Users take part. Only the purchases made right after the Screen are counted.        |
| A variant shows nothing or the default experience, or the Success KPI is a Custom Event  | Full measurement  | Users are left out of the test. They get what they would get without the campaign.  |

The Console tells you which case applies, in the campaign form and in the results, with the share of your app starts on SDK 6.3 or later.

# How do Purchasely A/B tests work?

## How is Cohort Assignment done?

Cohort assignment refers to the process of dividing users into groups (cohorts) that will experience either the control or the variant. This should be done as follows:

1. **Random Assignment**: Users should be randomly assigned to either the control or the variant group. This ensures that the groups are comparable and that any differences in outcomes can be attributed to the variations being tested rather than other factors.
2. **Consistent Experience**: Once a user is assigned to a cohort, they should consistently experience the same version throughout the testing period. This avoids contamination of results and ensures that the user’s behavior is influenced by only one version.
3. **Balanced Distribution**: Efforts should be made to ensure that the groups are balanced in terms of size and demographics, which helps in obtaining statistically significant results.

<br />

## Why is Randomization Important?

Randomization is crucial for the following reasons:

1. **Eliminates bias**: Randomly assigning users to groups eliminates selection bias, ensuring that each cohort is representative of the overall population.
2. **Ensures fair comparison**: Randomization ensures that any external factors are equally distributed across both groups, making it possible to attribute any differences in outcomes to the variations being tested rather than to confounding variables.
3. **Statistical validity**: Randomization is fundamental to the statistical methods used to analyze A/B test results. It underpins the assumptions of many statistical tests, allowing for valid inferences and conclusions.

## What is the randomization process in Purchasely

In Purchasely, when an end user is exposed to an A/B test, the cohort is assigned to the user by leveraging the `user ID` (if the user is logged-in) or the `anonymous user ID` otherwise. The Purchasely Platform is in charge of this assignment.

The assignment has three steps:

1. Purchasely calculates a number between 0 and 99 from the campaign and the ID of the user. This number is the `user bucket value`.
2. The weights of the variants divide the range from 0 to 99. With the weights 50/50, the numbers from 0 to 49 give variant A and the numbers from 50 to 99 give variant B.
3. The user gets the variant of their number. The same ID always gives the same number, so the user sees the same variant each time.

The diagram below shows these steps with example users. The numbers are the real results of the calculation. The next steps show what happens when a user signs in, and in a second A/B test.

<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#variants"
  title="How a user gets a variant"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

> 📘 A small number of users does not give the exact weights
>
> Purchasely does not count the users to balance the variants. Go to step 3 of the diagram, **Split**: with the weights 50/50, 100 visitors give 54 users in variant A and 46 in variant B. This is normal. With more users, the result comes closer to the weights.

The `user bucket value` is a number between 0 and 99, associated with the current `user ID` / `anonymous ID`, computed as follows. The example hashes the `user ID` alone to show the computation; the value actually hashed also contains an identifier of the campaign: see [How does randomization work with multiple A/B tests?](#how-does-randomization-work-with-multiple-ab-tests).

```php User bucket value computation
user_id = "abcd-efgh-ijkl-mnop"  
Compute MD5Hash("abcd-efgh-ijkl-mnop") => 0x6ee2661c8970b107aa7ebce3ecc303fd  
Take the first 8 hex digits of 0x6ee2661c8970b107aa7ebce3ecc303fd => 0x6ee2661c  
Convert 0x6ee2661c from HEX to INT => 1860331036  
Apply 1860331036 MODULO 100 => 36
user_bucket_value = 36
  
```

<Embed url="https://jsfiddle.net/hq1gauL4/2/embedded/result" provider="jsfiddle.net" href="https://jsfiddle.net/hq1gauL4/2/embedded/result" typeOfEmbed="jsfiddle" title="undefined" html="%3Ciframe%20class%3D%22embedly-embed%22%20src%3D%22%2F%2Fcdn.embedly.com%2Fwidgets%2Fmedia.html%3Furl%3Dhttps%253A%252F%252Fjsfiddle.net%252Fhq1gauL4%252F2%252Fembedded%252Fresult%26type%3Dtext%252Fhtml%26schema%3Djsfiddle%26display_name%3DjsFiddle%26src%3Dhttps%253A%252F%252Fjsfiddle.net%252Fhq1gauL4%252F2%252Fembedded%252Fresult%22%20width%3D%22600%22%20height%3D%22400%22%20scrolling%3D%22no%22%20title%3D%22jsFiddle%20embed%22%20frameborder%3D%220%22%20allow%3D%22autoplay%3B%20fullscreen%3B%20encrypted-media%3B%20picture-in-picture%3B%22%20allowfullscreen%3D%22true%22%3E%3C%2Fiframe%3E" />

<br />

Because the `user ID` / `anonymous ID` remain consistent over time, this user will remain assigned the same `user bucket value` as long as they don't:

* sign-out or sign-in with a different user account for logged-in users
* uninstall / reinstall the app for an anonymous user

The cohort assignment by the Purchasely Platform works as follows:

```php Cohort assignment
Case 1/
  Split Variants A/B = 50/50
  => Variant A range = [0-49]
  => Variant B range = [50-99]
  users with user_bucket_value = 21 are assigned to Variant A
  users with user_bucket_value = 51 are assigned to Variant B

Case 2/
  Split Variants A/B/C = 33/33/34
  => Variant A range = [0-32]
  => Variant B range = [33-65]
  => Variant C range = [66-99]
  users with user_bucket_value = 21 are assigned to Variant A
  users with user_bucket_value = 51 are assigned to Variant B
  users with user_bucket_value = 71 are assigned to Variant C
    
```

### Maintaining variant consistency when users sign-in

Since the randomization process depends on different IDs based on whether the user is signed in (`user ID`) or not (`anonymous user ID`), an anonymous user who later signs in may be assigned a new `user bucket value`, potentially placing them in a different variant group.

**With SDK 6.3.0 and later, the user keeps their variant at sign-in.** The SDK stores the variant and sends it with each request until the A/B test ends. The SDK erases it when the user logs out or when another user signs in. A reinstall of the app also erases it.

**With an earlier SDK version, or to follow a third-party A/B testing platform**, set the [Custom User Attribute](custom-user-attributes) `ply_ab_test_user_id`. You do not need to declare it in the Console:

* If you are using a third-party A/B testing platform, you can set the attribute `ply_ab_test_user_id` with the value of the `3rd-party user ID` or `3rd-party variant ID`.
* If you wish to continue using the `anonymous user ID` even after the user signs in, you can assign the Purchasely `anonymous user ID` to it:

  <br />

  ```swift Swift
    //Set one attribute by key and value
    Purchasely.setUserAttribute(withStringValue: Purchasely.anonymousUserId, forKey: "ply_ab_test_user_id")
  ```
  ```kotlin Kotlin
  //Set one attribute by key and value
  Purchasely.setUserAttribute("ply_ab_test_user_id",  Purchasely.anonymousUserId)
  ```
  ```typescript React Native
  //Set one attribute by key and value
  Purchasely.setUserAttributeWithString("ply_ab_test_user_id", Purchasely.getAnonymousUserId());
  ```
  ```dart Flutter
  //Set one attribute by key and value
  String anonymousId = await Purchasely.anonymousUserId;
  Purchasely.setUserAttributeWithString("ply_ab_test_user_id", anonymousId);
  ```
  ```javascript Cordova
  //Set one attribute by key and value	
  Purchasely.setUserAttributeWithString("ply_ab_test_user_id", Purchasely.getAnonymousUserId());
  ```

<br />

When set, the `ply_ab_test_user_id` will be used by the platform to compute the `user bucket value` and determine the associated cohort.

## How does randomization work with multiple A/B tests?

Each test has its own draw. The value hashed is an identifier of the campaign followed by the `user ID` (or the `anonymous user ID`, or `ply_ab_test_user_id` when it is set):

```php User bucket value for one campaign
Compute MD5Hash("<campaign identifier>_<user ID>")
Take the first 8 hex digits, convert them from HEX to INT, apply MODULO 100
=> user_bucket_value for this A/B test, between 0 and 99
```

So the variant of a user in one test tells nothing about their variant in another test, even when the two tests have the same weights.

When several tests must be read together, select **Synchronized with a group** in the **Advanced parameters** of each campaign and give them the same group. The value hashed is then the name of the group followed by the `user ID`. With the same weights in the same order, a user gets the same position (control, first variant, second variant...) in all the tests of the group.

With SDK 6.3 and later, the SDK stores the variant of the user and sends it back with each request. The user keeps this variant until the test ends.

<br />

# How are Purchasely A/B tests results computed?

The Purchasely Platform leverages its analytics to determine the performance of each variant.

## Events captured

The following events are captured:

[UI / SDK Events](ui-sdk-events-list):

* `PRESENTATION_VIEWED`
* `EXPERIMENT_ASSIGNED` and `EXPERIMENT_EXPOSED` *(>= SDK v6.3)*

[Custom Events](custom-events):

* the Custom Event selected as the Success KPI of the campaign *(>= SDK v6.3)*

[Lifecycle Events](lifecycle-events):

* `SUBSCRIPTION_STARTED`
* `SUBSCRIPTION_RENEWED`
* `SUBSCRIPTION_TERMINATED`
* `SUBSCRIPTION_REFUNDED_REVOKED`

[Offer Events](offer-events):

* `TRIAL_STARTED` / `INTRO_STARTED`
* `TRIAL_CONVERTED` / `INTRO_CONVERTED`
* `TRIAL_NOT_CONVERTED` / `INTRO_NOT_CONVERTED`

[Transactional Event](transactional-event):

* `TRANSACTION_PROCESSED`

<br />

## How a purchase or an event is linked to a variant

| SDK version                                      | How it is linked                                                                                                                                                                                                                              |
| :----------------------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| SDK 6.3 and later                                | The SDK stores the A/B tests of the user with their variant, and sends this list with every purchase and every Custom Event. A purchase or a Custom Event counts for the variant as long as the test runs, wherever it happens in the app. |
| Earlier SDK versions                             | The SDK passes the variant from Screen to Screen, as described below. Only the purchases made right after the Screen of the test are counted.                                                                                                |

An A/B test has no attribution window: the variants are compared with each other over the same period, so the test needs none. The [attribution window](campaign-configuration#attribution-window) only applies to a campaign without A/B test.

## Attributes `ab_test_id` and `ab_test_variant_id`

The A/B test and each of its variants have an ID.

All the events listed above will carry them, in the attributes `ab_test_id` and `ab_test_variant_id`, when they are triggered from a Screen displayed by an A/B test.

The SDK and the backend are in charge of keeping things consistent:

* On the backend side, every lifecycle, transactional or offer event following a subscription that started from an A/B test will carry the attributes.
* On the SDK side, the attributes are attached to the `PRESENTATION_VIEWED`. They will be automatically forwarded for all the sub-sequent Paywalls / Screens that might be opened directly from this first Screen
  * E.g.: if a second Paywall presenting all the plans is accessed by the User by clicking on a link “See all plans” from the first Paywall, the second Paywall will be considered as associated to the A/B test.
  * However, if the user closes the Paywall, continues browsing the app and opens another Paywall from a different placement on which no A/B testis currently active, the events (both SDK side and server side) will not carry the attributes and therefore will not be counted in the A/B test data.

## What is the Statistical Significance?

Statistical Significance is a mathematical measure used to determine whether the observed effect in an A/B test is likely to be due to something other than random chance. 

It helps in making inferences about the population based on sample data. 

When an experiment’s results are statistically significant, it implies that the observed differences are likely reflective of true differences in the population rather than random variability.

## How is the Statistical Significance computed?

For each variant, the Purchasely Platform computes the **probability to beat the control**. It is computed whatever the number of variants: each variant is compared with the control. It is computed for every Success KPI, revenue included:

| Success KPI                                                       | Method                                                                                                                                  |
| :---------------------------------------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------- |
| Conversion to Offer Price, Conversion to Full Price, Custom Event | Bayesian test on the conversion rate ([formula](https://www.evanmiller.org/bayesian-ab-testing.html#mjx-eqn-binary_ab_pr_alpha_b))                                           |
| One-Time Purchase                                                 | Bayesian test on the number of purchases per user                                                                                       |
| Total Revenue, ARPU, ARPPU                                        | Comparison of the average revenue of the variant with the average revenue of the control (Welch's test), from 30 users in each of them |

The probability is computed from the data up to 2 days ago, so the first one comes 2 days after the start of the test. The Console calls a winner when a variant stays above 95 % for 7 days in a row.

The Console also checks that the observed split between the variants matches their weights. When it does not, the results are marked **Unreliable** and must not be read.

See [Identifying your A/B test winner](ab-test-results) to read these results.

### Revenue, ARPU and ARPPU

The `Revenue` is computed by aggregating the revenue carried by the all the sub-sequent `TRANSACTION_PROCESSED` events for each variant (linked to the variant as described above). `Revenue` include the VAT and App store fees.

The `ARPU` (Average Revenue Per User) is computed by dividing the aggregated revenue by the number of users of each variant: exposed users or assigned users, as described in [Results by variant](ab-test-results#results-by-variant).

The `ARPPU` (Average Revenue Per Paying User) is computed by dividing the aggregated revenue by the number of paying users associated with each variant.

# What kind of A/B tests can be run using Purchasely?

The Purchasely Platform allow you to run the following A/B tests:

* `In-App experience` A/B tests: each variant displays a Screen or a Flow, or displays nothing.\
  These Screens can be:
  * either configured via the Purchasely Screen Builder and rendered by the Purchasely SDK
  * either handled directly by your app, such as your existing / legacy Paywall, by leveraging the feature [Use Your Own Paywall](bring-your-own-paywall).\
    [More information on the variants here](ab-test-configuration#variant-set-up).
* `In-App pricing` A/B tests: each variant applies its own set of offerings in the app. The same Screens then present different Plans, which allows to associate SKU with different Regular Price or Introductory Offers.\
  [More information on the A/B test types here](ab-test-configuration#switch-the-ab-test-on).

> 📘 Which KPIs can decide an A/B test?
>
> * **SDK 6.3 and later**: a KPI related to an In-App Transaction (conversion, one-time purchase, revenue, ARPU, ARPPU) or a [Custom Event](custom-events) sent by your app.
> * **SDK versions before 6.3**: the KPIs used to compute the performance of each variant must be related to an In-App Transaction (purchase of a One-Time Purchase or of an In-App Subscription).

<br />

# A/B Test best practices

When running A/B test, we advise you to:

1. **Define hypothesis on what you are looking to validate**.\
   By doing so, you will learn even when experiments fail (e.g.: variant B fails to beat variant A) or when it can't reach the Statistical Significance.\
   *E.g.:*
   1. \_*We make the hypothesis that a Blinkist-like Paywall leveraging the Steps components might help build trust by reassure users and might therefore increase the conversion to trial and the conversion to paid.*
   2. *We make the hypothesis that adding social proof to the Paywall (reviews) might increase the conversion to trial and the conversion to paid.*
   3. *We make the hypothesis that increasing the price for the Yearly Plan by X% might decrease a the conversion by Y% but increase the ARPU (Average Revenue Per User) or ARPPU (Average Revenue Per Paying User) by Z%.*
2. **Be bold in your hypothesis but do not change everything**\
   What you are trying to do at first, is to move the needle. Try to have substantial differences between the different variants of your Screen or between your Offers / Prices.\
   When differences are too subtle, the Statistical Significance might be harder to get to, which will slow down your learning and growth pace.\
   Start with bold choices and refine in a second time once you are sure that you've been able to move the needle and you know that you are working in the good direction.\
   On the other hand, don't change everything between the different paywalls you are testing. If you do that, you will not be able to determine what was the key thing that you changed that made the difference.
3. **Keep the number of variants low**.\
   Each variant takes a share of your traffic, so each one needs more time to reach the Statistical Significance.
4. **Wait until the Console calls a winner**.\
   The Console calls a winner when the probability of a variant to beat the control stays above 95 % for 7 days in a row. Below that, the fluctuations in the performance of each variant might be due to chance.\
   Note: the time it takes to reach this depends on 2 things:

* the number of Users exposed to each variant - the bigger the sample, the faster.
* the gap of performance between the variant and the control - the bigger the gap, the faster.

5. **Make sure that you run your A/B test on a period of time which is sufficiently representative of a typical business cycle**.\
   Even if you reach the statistical significance quickly, we advise you to wait between 1 and 2 extra weeks before making conclusions.\
   In the best case scenario, wait until the Introductory Offer is finished for most of the users.

> 📘 Going further: measuring business impact
>
> A/B test results in the Console show leading KPIs (conversion, uplift). To measure the downstream business impact (retention, revenue, LTV), see [Measuring the Impact of In-App Experiences](measuring-experiment-impact).
