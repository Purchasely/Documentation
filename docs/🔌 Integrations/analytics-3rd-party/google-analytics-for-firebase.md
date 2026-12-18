---
title: Google Analytics for Firebase
excerpt: >-
  This section describes how to integrate Google Analytics for Firebase with
  Purchasely
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
Purchasely can send all your transactional events to Firebase through Google Analytics to enrich your users data. These events can then be used in Google Analytics, Firebase, Big Query...

> 📘 Read through [Google Analytics for Firebase documentation](https://firebase.google.com/docs/analytics) to setup your Firebase project with Google Analytics. Google Analytics integration needs to be enabled before continuing.

<br />

# Events

<EventsIntegration />

<br />

# Associate your users

In order to associate those events back to your users, you will need to configure the Purchasely SDK to give us the `firebaseAppInstanceId` value:

```swift Swift

if let firebaseAppInstanceId = Analytics.appInstanceID() {
	Purchasely.setAttribute(.firebaseAppInstanceId, value: firebaseAppInstanceId)
}
```
```kotlin Kotlin
FirebaseAnalytics.getInstance(applicationContext).appInstanceId.addOnSuccessListener {
    Purchasely.setAttribute(Attribute.FIREBASE_APP_INSTANCE_ID, it)
}
```
```javascript ReactNative
/*
 Reference : https://rnfirebase.io/analytics/usage#app-instance-id
*/

import analytics from '@react-native-firebase/analytics';

async function getInstanceId() {
  const id = await analytics().getAppInstanceId();
  id && Purchasely.setAttribute(Attributes.FIREBASE_APP_INSTANCE_ID, id);
}
```
```javascript Cordova
// Add plugin firebase-x to your project
// https://ionicframework.com/docs/native/firebase-x

//Retrieve the Firebase App Instance Id and forward it to Purchasely
FirebasePlugin.getId(function(appInstanceId) {
    Purchasely.setAttribute(Purchasely.Attribute.FIREBASE_APP_INSTANCE_ID, appInstanceId);
}, function(error) {
    console.error(error);
});
```

> 📘 You can always give your custom User ID to Analytics if you need more detailed metrics, as detailed in[ Set a User ID documentation](https://firebase.google.com/docs/analytics/userid). But make sure it matches the `vendor_id` you give to Purchasely to avoid discrepancies.

## How Purchasely uses the App Instance ID

- The SDK keeps the Firebase App Instance ID in memory only. Call `setAttribute` at each app start, before a purchase.
- Purchasely stores the ID on the Purchasely user when the SDK sends a purchase, a restore or a user transfer. A new value replaces the previous value.
- Later server events of this user, renewals included, use the last stored value.
- Without a stored ID, Purchasely sends no event to GA4 for that user.
- When an anonymous user logs in on the same device, the stored ID stays. The `user_id` of the requests changes to the user ID of your app.

<br />

# Configure the integration in the Purchasely Console

Go in the "External integrations" section, and open the edition form for Firebase:

<Image align="center" className="border" border={true} src="https://files.readme.io/9b03438-firebase1.png" />

<Image align="center" className="border" border={true} src="https://files.readme.io/4a8eeb6-firebase2.png" />

For each platform, you will find your Firebase App ID in your Firebase Project settings:

<Image align="center" className="border" border={true} src="https://docs.purchasely.com/~gitbook/image?url=https%3A%2F%2Ffiles.gitbook.com%2Fv0%2Fb%2Fgitbook-legacy-files%2Fo%2Fassets%252F-MHAzdlUVqKyZvwTnNIE%252F-MX7ErI23u2HnavK6KyA%252F-MX7Hqr_smhS9lIGbBnr%252Fimage.png%3Falt%3Dmedia%26token%3D3190ff02-1db7-4a7c-b194-6538c9699d03&width=768&dpr=2&quality=100&sign=76080560&sv=1" />

<br />

# Retrieving API secrets

Go to your Firebase project Settings > Integration > (Google Analytics) Manage:

<Image align="center" className="border" border={true} src="https://files.readme.io/3f33f193ffc591cd4dd31ebb1407e9ad942b3219467463e729ed04ef248fb824-image.png" />

<br />

Click on your linked Google Analytics account, to open Google Analytics settings:

<Image align="center" className="border" border={true} src="https://files.readme.io/fab23def2921ae9f03ee348da188f91eb0584e677de153629d5ed4585695a3a7-image.png" />

<br />

In the ***Google Analytics Admin*** section, make sure you have selected the correct project. Then click on ***Data Streams***:

<Image align="center" className="border" border={true} src="https://files.readme.io/07d0e1c21004c8cf343846f9809de097459f2645c3abb8d759a9bb0f6a2343b7-image.png" />

<br />

Click on one of your apps (make sure they match the apps that you are configuring in Purchasely!):

<Image align="center" className="border" border={true} src="https://files.readme.io/aafff603250357c208ad682161e0cc64c7e1478e2a5c260289fc7c314fb6d8c4-image.png" />

<br />

Go to the ***Additional settings*** section, then click on ***Measurement Protocol API secrets*** section:

<Image align="center" className="border" border={true} src="https://files.readme.io/ad5b5b9392e40fbd695ff711e4b7987cd76916cec3c6774369555a25b701919d-image.png" />

<br />

***Review terms***, then click on ***Create***:

<Image align="center" className="border" border={true} src="https://files.readme.io/ccbf2c0af6e06fbbaaa39593d29516377633b3771051f05925b7a2aaa15efdd1-image.png" />

<br />

Give an appropriate nickname to the API secret (e.g. "Purchasely Platform"), then click ***Create***:

<Image align="center" className="border" border={true} src="https://files.readme.io/9446c69fe654a939dd9af6ed45ba6e3d6a41ae104d76b1623446f07c42796ca3-image.png" />

<br />

You can finally copy the obtained ***Secret*** value into Purchasely ***API Secret*** for the relevant platform.

> 📘 You will need to repeat the procedure for each platform.

Don't forget to toggle the Integration Enabled switch on the ***Account Parameters*** page.

<br />

# Customizing Server Event Names

If you want to, you can rename events sent to Google Analytics:

<Image align="center" className="border" border={true} src="https://files.readme.io/1353368-firebase3.png" />

> 📘 Event names must be 40 characters or fewer, may only contain alphanumeric characters and underscores, and must start with an alphabetic character. See Google Analytics documentation on [Limitations](https://developers.google.com/analytics/devguides/collection/protocol/ga4/sending-events?client_type=firebase#limitations) for more info.

<br />

# GA4 request

Purchasely sends one request of the GA4 Measurement Protocol for each server event that is enabled in the Console, when the user has a [stored Firebase App Instance ID](#how-purchasely-uses-the-app-instance-id). The request uses the API secret and the Firebase App ID of the platform of the purchase (iOS or Android).

```text
POST https://www.google-analytics.com/mp/collect
```

The body has these fields:

| Field | Value |
| :-- | :-- |
| `app_instance_id` | The Firebase App Instance ID that your app gave to the SDK. |
| `user_id` | The user ID that your app gave to the SDK. For an anonymous user, it is `anonymous-` followed by the Purchasely anonymous user ID. |
| `events` | The list of events of the request. |

Each event has these fields:

| Field | Value |
| :-- | :-- |
| `name` | The name of the Purchasely server event, for example `SUBSCRIPTION_RENEWED`, or the custom name set in the Console. |
| `timestamp_micros` | The time when Purchasely created the event. The time of the store purchase is in `purchased_at`. |
| `params` | The parameters of the event. |

Purchasely sends no user property. Each server event has its own switch in the integration settings of the Console.

<br />

# GA4 event parameters

Each parameter of the table below has the same meaning as the attribute with the same name in [Server events attributes](server-events-attributes). GA4 receives only the parameters of this table. Purchasely sends only the parameters that have a value. The parameters are in this order of priority:

| Priority | Group | Parameters |
| :-- | :-- | :-- |
| 1 | Revenue | `amount_in_{currency}` (only on `TRANSACTION_PROCESSED`), `cumulated_revenues_in_{currency}`, `source_event_name` |
| 2 | Catalog and store | `environment`, `store`, `store_country`, `plan`, `previous_plan`, `product`, `store_product_id`, `purchase_type` |
| 3 | Identifiers | `store_transaction_id`, `store_original_transaction_id`, `purchasely_subscription_id`, `purchasely_one_time_purchase_id` |
| 4 | Status and dates | `subscription_status`, `offer_type`, `purchased_at`, `original_purchased_at`, `next_renewal_at`, `grace_period_expires_at`, `auto_resume_at`, `defer_end_at` |
| 5 | User | `user_id`, `anonymous_user_id` |
| 6 | Attribution | `placement`, `presentation`, `audience`, `ab_test`, `ab_test_variant`, `flow`, `content_id` |
| 7 | Offer details | `offer_identifier`, `promotional_offer_id`, `offer_code_ref_name`, `previous_offer_type` |
| 8 | Other | `effective_next_renewal_at`, `is_family_shared`, `device_type` |

- `{currency}` is the default integration currency of the app, in lower case. For example: `amount_in_eur`.
- `environment` is `SANDBOX` or `PRODUCTION`.
- GA4 accepts 25 parameters for each event. When an event has more than 25 parameters with a value, Purchasely sends the first 25 in the order above. An event with 25 parameters or less is sent complete.
- The integration does not send the transfer IDs (`transferred_from_user_id`, `transferred_from_anonymous_user_id`, `transferred_to_user_id`, `transferred_to_anonymous_user_id`) and the `commitment_*` attributes.
- These values are not available in GA4: a renewal count, a net amount (without tax or store commission) and the store commission.

<br />

# Revenue and the purchase event

Use `TRANSACTION_PROCESSED` for revenue: first purchases, trial conversions, renewals and refunds. A free trial creates no `TRANSACTION_PROCESSED`.

With each `TRANSACTION_PROCESSED`, the same request carries a second event with the GA4 name `purchase`. The Console has a switch for this event: **Send the GA4 purchase event**, in the Account parameters of the integration. The switch is on by default. When the switch is off, Purchasely sends the `TRANSACTION_PROCESSED` event only. The switch also controls the `refund` event of a refund (see [Amounts and refunds](#amounts-and-refunds)). The `TRANSACTION_PROCESSED` event does not change. A custom name does not rename it.

The `purchase` event has these parameters:

| Parameter | Value |
| :-- | :-- |
| `currency` | The currency of the customer. |
| `value` | The amount in that currency, taxes included. |
| `transaction_id` | The unique ID of the Purchasely event. It is not the store transaction ID. |
| `affiliation` | The store. |
| `coupon` | The offer identifier, when there is one. |
| `items` | One item. `item_id` is the plan ID. |

It also has the parameters `environment`, `source_event_name`, `plan`, `product`, `store_product_id`, `store_transaction_id`, `store_original_transaction_id`, `purchasely_subscription_id` and `purchasely_one_time_purchase_id`. The event has each of these parameters only when it has a value.

## Example request

This request is for a renewal. It has a `TRANSACTION_PROCESSED` event with `source_event_name` set to `SUBSCRIPTION_RENEWED`, and its `purchase` event.

```json
{
  "app_instance_id": "{FIREBASE_APP_INSTANCE_ID}",
  "user_id": "{USER_ID}",
  "events": [
    {
      "name": "TRANSACTION_PROCESSED",
      "timestamp_micros": 1760000000000000,
      "params": {
        "amount_in_eur": 9.99,
        "cumulated_revenues_in_eur": 29.97,
        "source_event_name": "SUBSCRIPTION_RENEWED",
        "environment": "PRODUCTION",
        "store": "{STORE}",
        "plan": "{PLAN_ID}",
        "product": "{PRODUCT_ID}",
        "store_product_id": "{STORE_PRODUCT_ID}",
        "store_transaction_id": "{STORE_TRANSACTION_ID}",
        "store_original_transaction_id": "{STORE_ORIGINAL_TRANSACTION_ID}",
        "purchasely_subscription_id": "{PURCHASELY_SUBSCRIPTION_ID}",
        "purchased_at": "{PURCHASED_AT}",
        "user_id": "{USER_ID}"
      }
    },
    {
      "name": "purchase",
      "timestamp_micros": 1760000000000000,
      "params": {
        "currency": "EUR",
        "value": 9.99,
        "transaction_id": "{PURCHASELY_EVENT_ID}",
        "affiliation": "{STORE}",
        "items": [
          { "item_id": "{PLAN_ID}" }
        ],
        "environment": "PRODUCTION",
        "source_event_name": "SUBSCRIPTION_RENEWED",
        "plan": "{PLAN_ID}",
        "product": "{PRODUCT_ID}",
        "store_product_id": "{STORE_PRODUCT_ID}",
        "store_transaction_id": "{STORE_TRANSACTION_ID}",
        "store_original_transaction_id": "{STORE_ORIGINAL_TRANSACTION_ID}",
        "purchasely_subscription_id": "{PURCHASELY_SUBSCRIPTION_ID}"
      }
    }
  ]
}
```

## Amounts and refunds

- For the App Store and Google Play, the amount is the price of the period that Purchasely records from the store data, taxes included. It is not a payout amount.
- For a refund, Purchasely sends a new `TRANSACTION_PROCESSED` with a negative amount. In the same request, it sends the GA4 `refund` event in place of the `purchase` event.
- The `refund` event has the `transaction_id` of the `purchase` event of the same charge, and a positive `value` in the currency of the customer. Its other parameters are the same as the parameters of the `purchase` event.
- When Purchasely cannot find the `purchase` event of the charge, the `refund` event has its own `transaction_id`.
- When Purchasely does not know the amount of a refund, it sends a `purchase` event with no `value` in place of the `refund` event.

## Duplicates

- Purchasely creates one charge at most and one refund at most for each subscription period.
- Google Analytics [deduplicates `purchase` events](https://support.google.com/analytics/answer/12313109) that have the same transaction ID.
- The Firebase SDK also [collects purchase events by itself](https://support.google.com/analytics/answer/9234069): `in_app_purchase`, `app_store_subscription_convert` and `app_store_subscription_renew`. Google Analytics adds these events and the `purchase` events in its revenue metrics. To avoid counting revenue twice, use one source only.
- The switch turns off only the GA4 `purchase` and `refund` events. It does not change `TRANSACTION_PROCESSED`. Before you turn it off, check your other tracking. It must report the same purchases, renewals and refunds in each report that you use.
- Google Analytics does not export `app_store_subscription_convert`, `app_store_subscription_renew` and `app_store_refund` to BigQuery. It collects `app_store_refund` on Android only.
- The recommended source for subscription revenue is `TRANSACTION_PROCESSED` with `amount_in_{currency}`.

<br />

# Sandbox events

Sandbox events of iOS and Android go to the same Firebase app as production events. Filter them with the `environment` parameter.

<br />

# Delivery of events

- Purchasely sends the event to GA4 some seconds after it creates the event. Renewal and refund events come from the store server notifications, so the app does not need to be open.
- When GA4 does not answer with a success, Purchasely sends the request again.
- Purchasely does not send an event that is more than 24 hours old. Purchasely cannot send an event again on request.
- The integration sends only the events created after you enable it. Past subscriptions are not synchronized.
- The Console shows the deliveries of each event on the page of the event: time, request and answer.

<br />

# Firebase A/B Testing and audiences

Purchasely sends no Firebase experiment data. Google decides how it joins server events to a user, a session or an audience.

Purchasely sends no `session_id`. GA4 thus does not join these events to a session of the app.

Google documents these limits for server events:

- [24 hours](https://developers.google.com/analytics/devguides/collection/protocol/ga4/sending-events?client_type=firebase) after the start of a session to join that session. This applies only to requests that carry the `session_id` of the session.
- [48 hours](https://developers.google.com/analytics/devguides/collection/protocol/ga4/sending-events?client_type=firebase) for key event attribution.
- [42 days](https://developers.google.com/analytics/devguides/collection/protocol/ga4/use-cases) after the last activity of the app instance for audiences.
