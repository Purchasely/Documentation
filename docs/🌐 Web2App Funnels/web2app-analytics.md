---
title: Web2App analytics
excerpt: >-
  Follow the sessions, purchases, revenue and redemptions of your web funnels in
  the Analytics tab of the Console.
deprecated: false
hidden: false
metadata:
  title: Web2App analytics
  description: >-
    How to read the Analytics tab of Web2App Funnels: KPIs, conversion funnel,
    user journey, revenue attribution and web sessions.
  robots: index
next:
  description: Next, frequently asked questions and known limitations.
  pages:
    - slug: web2app-faq
      title: FAQ & known limitations
      type: basic
---
The **Analytics** tab shows how your web funnels perform, from the first page view to the activation in your app. Use it to find the step where you lose visitors and the campaigns that bring revenue.

To open it, go to **Web2App Funnels** in the Console and select **Analytics**.

> 📘 **Before you start**
>
> * Complete the required steps of the **Setup** tab. Until then, the tab shows a blurred preview with sample numbers.
> * To see production data, your Web2App contract must be active. The sandbox data is available before that.
> * Your Console role must give access to the dashboards. If you do not see the tab, contact an administrator of your account.

<br />

# Select the data

| Control | What it does |
| :-- | :-- |
| **Production / Sandbox** | Shows the data of your live funnels or of your tests. The two are never mixed. |
| **Date range** | Sets the period. The default is the last 30 days. Days are in UTC. |
| **Filters** | Keeps only the sessions that match a UTM campaign, a UTM source, a country or a Web2App funnel. You can combine filters. |

The charts always show one column for each day. The Daily / Weekly / Monthly selector does not change them.

> 📘 **What is a session?**
>
> A session is one visit to a web funnel. Its campaign, source, country and funnel come from the first page that the visitor sees. All the later events of the visit, such as the purchase, keep these values.

<br />

# KPIs

Five cards are at the top of the tab, whatever the view.

| KPI | Definition |
| :-- | :-- |
| **Sessions** | The number of web sessions that started in the period. |
| **Purchases** | The number of sessions with a subscription purchase. A session with two purchases counts once. |
| **Conversion rate** | Purchases / Sessions. |
| **Web revenue MTD** | The revenue of your web subscriptions since the first day of the current month. It includes renewals and subtracts refunds. |
| **Redemption rate** | Redemptions / Purchases. A redemption occurs when a subscriber activates the web purchase in your app. |

The small figure below each value is the change from the previous period of the same length. **pt** means percentage points.

**Web revenue MTD** does not follow the date range. It always covers the current month, and compares it with the same days of the previous month.

<br />

# Views

### Funnel

This view shows how many sessions reach each step:

| Step | The session counts when |
| :-- | :-- |
| **Landing / onboarding started** | The visitor sees the first page of the funnel. |
| **Paywall viewed** | The visitor sees a paywall. |
| **Checkout started** | The visitor taps a purchase button. |
| **Purchase completed** | The subscription starts. |
| **Redemption consumed** | The subscriber activates the purchase in your app. |

The percentage next to each step is the change from the step before it. For example, -60% on **Paywall viewed** means that 60% of the sessions left before the paywall.

The funnel follows the sessions that **started** in the period. If one of them converts later, the numbers of the period increase.

### Web2App Funnel

This view shows the full journey of one funnel, Screen by Screen. Select a funnel to see the path of your visitors from one Screen to the next, and where they leave.

The date range and the environment apply to this view. The other filters do not.

### Revenue

This view shows the revenue for each day and a table with the total for the period. Use **Group by** to select what you compare:

| Group by | Use it to |
| :-- | :-- |
| **UTM campaign** | Find the campaigns that bring revenue. The **Detail** column shows the main UTM source of the campaign. |
| **Flow** | Compare your funnels. The **Detail** column shows if the funnel is live, draft or archived. |
| **Plan** | See which plans sell on the web. |
| **Click ID** | Compare the ad networks: Meta (`fbclid`), Google (`gclid`), TikTok (`ttclid`) and X (`twclid`). |

The **Conv.** column is the conversion rate of the group: purchases / sessions. It is empty for plans, because a session has no plan before the purchase.

Each payment counts on its own day. A renewal counts for the campaign of the original session, even if this session started before the period.

### Sessions

This view shows the number of web sessions for each day. You can group them by flow, UTM source, UTM campaign, country or platform (iOS, Android, Web).

In the Revenue and Sessions charts, the eight largest groups have their own color. The smaller groups are added together in **other**. The group **none** contains the sessions without a value, for example the visits without a UTM parameter.

<br />

# Frequently asked questions

### From which date is the data available?

The data starts on October 1, 2026. A period before this date shows zero.

### Why do I not see my campaigns?

The campaign comes from the UTM parameters of the URL that the visitor opens. Make sure that the links in your ads contain `utm_source` and `utm_campaign`. Without them, the session is in the group **none**.

### Are one-time purchases included?

No. This tab covers subscriptions only.

### Why is the number of purchases different in the KPI and in the Funnel view?

The KPI counts the purchases that **occur** in the period. The Funnel view counts the purchases of the sessions that **started** in the period. A visitor who starts on the last day of a month and buys on the next day is in two different months.

### Why is the revenue different from my Stripe dashboard?

This tab shows only the subscriptions sold in your web funnels, not the other payments of your Stripe account. The amounts are converted to the default currency of your Purchasely dashboards.

### How do I see the results of an A/B test on a funnel?

The results are not in this tab. See [A/B testing Web Flows](web2app-ab-tests).
