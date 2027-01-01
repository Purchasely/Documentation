---
title: Configuring an A/B test
excerpt: >-
  This page provides a step-by-step guide to launching an A/B test from a
  campaign.
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
A/B testing paywalls are a great way to grow your business by minimizing risks and measuring the impact of changes. 

> 🚧 Legacy A/B tests are deprecated
>
> The A/B tests created from the **A/B Tests** section of the Console are deprecated. Those that run keep running, and their results stay available in that section. This documentation describes the A/B tests started from a campaign.

## Create an A/B test from a campaign

An A/B test is an option of a [Campaign](campaigns). See [What's new with SDK v6.3?](ab-tests#whats-new-with-sdk-v63) for what it brings.

1. In the Purchasely Console, open **Campaigns** and click **New campaign**. In the **A/B Tests** section, the button **New A/B test campaign** opens the same form, with the A/B test already switched on.
2. Fill the campaign as described in [Campaign configuration](campaign-configuration): brief, Success KPI, scheduling, Audience, Placements or trigger event.
3. Set the A/B test in the section **6 · What**, as described below.

### Switch the A/B test on

In the section **6 · What**, switch on **Run an A/B test on this campaign**. The switch can only be changed while the campaign is a draft.

Then choose the **A/B test type**:

* **In-App experience**: a Screen or a Flow per variant, displayed in the app.
* **In-App pricing**: a set of dynamic offerings per variant, applied in the app.

⚠️ Do not mix UI and price changes in one test: the results would be uninterpretable.

### Variant set up

An A/B test has one **control** and at least one variant. Every variant is measured against what the control users get.

**ID**: unique in the A/B test.

**Weight**: the share of the users of the Audience who get this variant. The weights must total 100. Click **Equalize** to split them evenly.

**Type**: what the users of this variant get.

| Type               | What the users get                                                                                                                                                    | Available for        |
| :----------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------------------- |
| Screen or Flow     | The Screen or the Flow you select.                                                                                                                                    | Control and variants |
| NONE               | Nothing: the campaign takes the slot and shows no Screen. On a Placement, the Placement is displayed empty; the Audience rules and the other campaigns do not apply. | Control and variants |
| Default experience | Exactly what they would get without this campaign: the next eligible campaign, else the rules of the Placement.                                                       | Control only         |

Use **NONE** or **Default experience** to measure whether an experience is worth showing at all.

When the campaign has several Placements or several events, choose between **Same content for all** and **Specific per placement** (or **Specific per event**), to give each variant its own content on each of them.

<Image src="https://files.readme.io/0a7ee18b2844d083f8176ca4a4c393b543ad349cd000fc0fe049826f702de8cf-image.png" border={true} />

> 🚧 Variants that only run on SDK 6.3 or later
>
> An A/B test with a **NONE** or a **Default experience** variant only runs on SDK 6.3 or later. Users on earlier SDK versions are left out of the test and get what they would get without the campaign. The form shows the share of your app starts on SDK 6.3 or later.

### Success KPI

The Success KPI of the campaign, in the section **2 · Success KPI**, decides the winner:

* **Conversion to Offer Price**, **Conversion to Full Price**, **One-Time Purchase**, **Total Revenue**, **ARPU** or **ARPPU**: the test runs on every SDK version. On SDK versions before 6.3, only the purchases made right after the Screen are counted.
* **Custom event**: the test only runs on SDK 6.3 or later. Custom Events are part of the **Extended Targeting** add-on.

A campaign with an A/B test has no attribution window. A purchase or a Custom Event counts for the variant of the user as long as the test runs.

### Advanced parameters

The section **7 · Advanced parameters** sets how this A/B test interacts with the other A/B tests of the app.

**Randomization**: how users are split between the control and the variants.

* **Independent** (default, and right for most tests): the test uses its own randomization key. Where a user lands in this test is unrelated to where they land in any other test.
* **Synchronized with a group**: all the tests of the group share the same randomization key. With the same split, a user lands in the same variant across those tests. Use it when tests must be read together, like a price test and its paywall test.

In the diagram below, go to step 5, **Next test**, to compare the two choices. With **Independent**, a user has one number for each test. With **Same group**, a user has one number for all the tests of the group.

<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#variants"
  title="How a user gets a variant"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

**Exclusions**: the A/B tests whose users must not enter this one. Select all the tests that you consider not compatible with it, running or finished.

* The exclusion is mutual: the users exposed to this campaign are also excluded from the selected campaigns.
* Being in the control counts as an exposure.
* A skipped user is treated like a user who does not match the Audience: the campaign is ignored for them.
* The SDK keeps the list of the A/B tests of a user on the device. It is erased when the user logs out and when the app is reinstalled.

<br />

<Image src="https://files.readme.io/e5e9f5e2daa2b291a5e8725b5346abddb8b4ece8f7ef688fccab825f0d323a6a-image.png" border={true} />

### Start, stop or cancel the A/B test

Click **Save as draft** to keep working on it, and **Start A/B test** whenever you are ready to run it.

* **While the test runs**, the Success KPI, the Audience, the Placements or events and the variants are frozen. You can still edit the brief and the end date. An A/B test with an end date completes at that date.
* **Stop A/B test**: the campaign stops serving every variant, and users get what they would get without it. Its numbers and its verdict stay visible in the **KPIs** tab.
* **Cancel A/B test**: for a test that is not valid (wrong setup, bug, split that does not match the weights). The campaign stops serving every variant and the results are not analysed.

A stopped or cancelled campaign cannot run again.

The results are described in [Identifying your A/B test winner](ab-test-results).

***

## Things to review before you launch a Price A/B test:

### 5 Dos of Price A/B test

> 📘 Note
>
> Please make sure that you have more than one plan in the Products and Plan section in order to perform a price A/B test.

Before launching your price A/B test, there are a few important things to review to ensure the test runs smoothly. Here are some tips to consider:

1. **Organize your Products and Plans**: Review how your Products and Plans are organized in the Purchasely Console. Google doesn't have a Subscription group concept, so we manage this for you based on how you set up your Products and Plans.
2. **Understand Subscription Groups**: In Purchasely, Products are equivalent to Subscription groups in Apple. Subscription groups play a vital role in 
   1. managing migration policy
   2. ensuring subscribers only see plans available in their subscription group
   3. preventing users from buying two subscriptions from the same group
   4. create a new subscription group only when you have to do a regular price testing
3. **Avoid Double Subscriptions**: Make sure users cannot double-purchase subscriptions during the test.
4. **Keep Prices Hidden**: Ensure that users do not see the price of the other variant during the test. In other words, don't show the price of variant A to variant B, and vice versa.
5. **Targeting the Same Users**: If you plan to target the same set of users for subsequent price tests, ensure that they are not included in the first test results to maintain the integrity of your data.

By following these tips, you can avoid potential issues and launch a successful price A/B test.