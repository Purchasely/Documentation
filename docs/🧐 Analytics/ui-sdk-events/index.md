---
title: UI / SDK Events
excerpt: This section provides an overlook on UI / SDK Events
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: View the full list of UI / SDK Events
  pages:
    - type: basic
      slug: ui-sdk-events-list
      title: List of UI/SDK events
---
<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#events"
  title="SDK events and custom events"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

# What are UI / SDK Events?

<UISDKEventsDefinition />

[The full list of UI / SDK Events is available here](ui-sdk-events-list)

# What are they used for?

UI / SDK Events are useful to:

* determine which Screens users are exposed to
* understand how they navigate throughout the app and the different touch-points and Placements
* understand how users interact with the Screens and Paywalls

They are sent to the Purchasely Platform to compute [Paywall Conversion Rates](screens-and-conversions).

<br />

# How do they reach the Purchasely Platform?

1. **The SDK saves the event on the phone**, for example when a Screen opens or when the user taps a button. If the app closes, the event is still there at the next start.
2. **The SDK sends the events** in small groups when the network is available.
3. **The event leaves the phone when Purchasely answers.** Without an answer, the SDK keeps the event and tries again later.

<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#event-delivery"
  title="How an event reaches Purchasely"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

Two things can make a number lower than you expect:

* **An event is late**, for example because the phone was offline. A late event keeps its first date in [`event_created_at`](ui-sdk-events-attributes), so your dashboards show the action when it happened. Look at the same period again a few hours later before you compare two tools.
* **An event does not exist.** If your app calls [`revokeDataProcessingConsent`](privacy-settings) for analytics, the SDK does not record the events of this user. Revenue does not change, because it comes from the [Server Events](server-events).

<br />

# How to leverage them by implementing an Event delegate inside the app?

<UISDKEventsEventDelegatedEventListener />

<br />

# What data is associated with UI / SDK Events

UI / SDK Events consist of JSON payloads. They all share a common structure and have a comprehensive set of attributes

[More details on UI / SDK Events Attributes](ui-sdk-events-attributes)
