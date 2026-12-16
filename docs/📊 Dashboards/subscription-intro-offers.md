---
title: Subscription Intro Offers
deprecated: false
hidden: false
metadata:
  robots: index
---
# About this page

The Subscription Intro Offers page shows what happens to your free trials and your paid introductory offers. For each period, it shows how many offers converted to the regular price, how many ended without a conversion and how many still run.

The page contains two charts:

| Chart | What it covers |
| :-- | :-- |
| **New free trials** | The subscriptions that started with a free trial. |
| **New paid trials** | The subscriptions that started with a paid introductory offer, for example 3 months at a reduced price. |

> 📘 **"Paid trial" means "paid introductory offer"**
>
> In the Console, a paid trial is an introductory offer with a price. Promotional offers and promo codes are not on this page. See [Understanding offer types](understanding-offer-types).

# ⚠️ The date is the start date of the subscription

Each bar is a **cohort**: the subscriptions that started in that period. A conversion counts in the period when the subscription started, not in the period when the conversion occurred.

> **Example:** a user starts a 1-month introductory offer on March 10. The offer converts to the regular price on April 10. The conversion counts in March.

This rule has two effects:

* **Recent periods are not complete.** Most of their offers still run. Wait until the offers of a period have ended before you read its conversion rate.
* **Past periods change.** The page shows the status of each subscription today. A bar changes each time an offer of that period converts, ends or has a failed payment.

# How to read the charts

The two charts work in the same way. Each bar has segments above and below the zero line. The line shows the conversion rate, with its scale on the right.

### Above the zero line

| Segment | Color | Meaning |
| :-- | :-- | :-- |
| **Converted** | Turquoise | The offer ended and the subscription continued at the regular price. |
| **Ongoing renewing** | Blue | The offer still runs and auto-renewal is on. The subscription will continue at the regular price if the payment succeeds. |

### Below the zero line

| Segment | Color | Meaning |
| :-- | :-- | :-- |
| **Not converted** | Red | The offer ended and the subscription did not continue. |
| **Ongoing non renewing** | Orange | The offer still runs, but the user turned off auto-renewal. The user keeps access until the end of the offer. The offer will not convert, unless the user turns auto-renewal on again. |
| **In Billing Retry** | Light red | The store could not collect a payment and tries again. The user does not have access. |
| **In Grace Period** | Light orange | The store could not collect a payment and tries again. The user keeps access during this time. |

The segments below the zero line have negative values. The sign only sets their position on the chart: -12 means 12 offers.

### Conversion rate

Conversion rate = Converted / (Converted + Not converted + In Billing Retry) x 100

Offers that still run and offers in grace period are not in the calculation.

> **Example:** 200 offers started in March. 90 converted, 50 did not convert, 10 are in billing retry and 50 still run. The conversion rate is 90 / (90 + 50 + 10) = 60%.

# Controls

### Granularity

Use the **Daily / Weekly / Monthly** selector to set the length of each cohort.

* **Daily**: one bar for each start day. Use it to see the effect of a launch or a campaign.
* **Weekly**: one bar for each start week. Use it to follow a trend with less noise.
* **Monthly**: one bar for each start month. Use it for reports and long-term comparisons.

### Filters

<DashboardFilters />

| Filter | Description |
| :-- | :-- |
| **Platforms** | iOS, Android or other stores |
| **Countries** | The store country of the subscription |
| **Plans** | One or more subscription plans |
| **Plan periodicity** | The billing cycle of the plan: weekly, monthly, yearly, etc. |

You cannot filter this page by Screen, placement, audience, campaign or A/B test. To measure the conversions of a Screen or a placement, use [Screens & Conversions](screens-and-conversions).

# Common use cases

* **Measure the quality of an offer**: read the conversion rate of the periods whose offers have all ended.
* **Estimate the conversions to come**: compare **Ongoing renewing** with **Ongoing non renewing** for a recent period. A large orange segment shows that many users already decided to leave.
* **Find payment problems**: look at **In Billing Retry** and **In Grace Period**. High values show that you lose conversions because of failed payments, not because of user decisions.
* **Compare platforms or plans**: apply one filter at a time and compare the conversion rates.

# Frequently asked questions

### What does "Paid trials ongoing non renewing" mean?

These are paid introductory offers that still run, but the user turned off auto-renewal. The cancellation is pending: the user keeps access until the end of the offer, then the subscription ends.

### Why is the conversion rate of the last period very low, very high or empty?

Most offers of a recent period still run, so the rate uses only a few offers. The rate is empty when no offer has converted, ended or entered billing retry. Read the rate again when the offers have ended.

### Why did the numbers of a past period change?

The page shows the status of each subscription today. Since your last visit, some offers of that period converted, ended or had a failed payment.

### Why is the number of conversions different in other dashboards?

[Subscription Activations](subscription-activations), [Paid Subscription Movements](paid-subscription-movements) and [Subscription Events](subscription-events) count each event on the day it occurs. This page counts it in the period when the subscription started.

### Why do I not see my promotional offers or my promo codes?

This page covers free trials and introductory offers only. To follow the other offers, open [Subscription Activations](subscription-activations) and group by **Offer types**.

### Are sandbox purchases and Family Sharing included?

Sandbox purchases are not included. The subscriptions that family members receive through Family Sharing are not included. The subscription of the purchaser is included.

### Why does a plan filter hide some iOS subscriptions?

On iOS, a user who changes plan keeps the same subscription. The filter uses the current plan of the subscription, not the plan of the introductory offer.
