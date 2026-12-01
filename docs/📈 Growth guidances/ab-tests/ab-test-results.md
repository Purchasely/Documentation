---
title: Identifying your A/B test winner
excerpt: >-
  This page describes how to leverage the data displayed for the A/B Tests you
  run Purchasely console to determine the performance of the variants.
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
> 🚧 Legacy A/B tests are deprecated
>
> The A/B tests created from the **A/B Tests** section of the Console are deprecated. Those that run keep running, and their results stay available in that section. This documentation describes the A/B tests started from a campaign.

Open the campaign in the **Campaigns** section and go to its **KPIs** tab. A campaign that is running, stopped or cancelled opens on this tab.

> ❗️ TODO Nico
>
> Image to insert here: `campaign-ab-test-results.png` (no capture from production yet: needs a running A/B test created from a campaign)

<Image align="center" className="border" border={true} src="TODO-NICO-UPLOAD/campaign-ab-test-results.png" />

## Verdict

The verdict box at the top says where the test stands:

| Verdict       | What it means                                                                                                                                           |
| :------------ | :------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Winner        | A variant beats the control on the Success KPI: its probability to beat the control stayed above 95 % for 7 days in a row.                             |
| No winner yet | A variant may lead, but its probability to beat the control is under 95 %, or it has not stayed above 95 % for 7 days in a row.                        |
| Control wins  | No variant beats the control.                                                                                                                           |
| Unreliable    | The observed split between the variants does not match their weights. Do not read the numbers: cancel the test and fix the setup.                      |
| No winner     | The test was stopped before a winner could be called.                                                                                                   |
| Cancelled     | The test was cancelled: its results were not analysed.                                                                                                  |

The first probability comes 2 days after the start of the test: it is computed from the data up to 2 days ago.

## Results by variant

The table **Results by variant** has one column for the control and one for each variant, with:

* **The Success KPI**, with the probability of the variant to beat the control and a status: *Significant*, *Not significant yet*, *Not significant*, *Worse than control*, *Unreliable* or *Not analysed*.
* **Exposed users** or **Assigned users**: the population on which the variants are compared.
* **Observed split**: the share of users in each variant, checked against the weights (*Split OK* or *Mismatch*).

The population depends on the variants:

* **Exposed users**, when every variant displays a Screen or a Flow, or shows nothing (NONE): the users who reached their variant (`EXPERIMENT_EXPOSED`).
* **Assigned users**, when the control is the Default experience: the users who entered the test (`EXPERIMENT_ASSIGNED`). The default experience is never displayed by the campaign, so it cannot count exposed users.

## Charts

Three views show the evolution day by day: **Lift vs control** (cumulative since the start, with its 95 % interval), **Values** and **Significance** (the probability to beat the control against the 95 % threshold).

## Users on SDK versions before 6.3

The table shows a notice when it applies:

* **Test limited to SDK 6.3 or later** (Custom Event as Success KPI, NONE or Default experience variant): the users on earlier versions were left out of the test.
* **Test open to every SDK version, with exposed users on a version before 6.3**: the notice gives their share. For these users, only the purchases made right after the Screen are counted, so the totals are understated. All the variants are affected the same way, so the comparison stays valid.

How the probability is computed is described in [How is the Statistical Significance computed?](ab-tests#how-is-the-statistical-significance-computed)
