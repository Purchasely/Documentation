---
title: Amplitude User Attributes Sync
excerpt: >-
  Send your Amplitude user properties to Purchasely Server Custom User
  Attributes in real time, with an Amplitude Webhook destination.
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
> 🚧 Pre-requisites
>
> This integration requires the **Extended Targeting** add-on on your Purchasely account. Without the add-on, the webhook accepts the calls but Purchasely does not store the attributes. To enable the add-on, contact us.
>
> **The Amplitude SDK and the Purchasely SDK must identify users with the same user ID.**

<br />

# General overview

The Amplitude **Webhook** destination sends the user properties of a user each time Amplitude receives an event or an Identify call for this user. Purchasely receives these calls and stores the properties as [Server Custom User Attributes](custom-user-attributes-api).

You then declare the attributes in the Console and use them in your <Glossary>Audience</Glossary>s, like the attributes that the SDK sets.

This integration uses the same storage and the same rules as the [Custom User Attributes API](custom-user-attributes-api). Only the endpoint is different: it accepts a high number of small calls, one user per call.

# Integrating Amplitude User Attributes Sync with Purchasely

## 1 - Identifying users with the same user ID

Purchasely matches each Amplitude user with a Purchasely user through the user ID.

Send the same user ID to Amplitude `setUserId()` and to `Purchasely.userLogin()`.

```swift
let userId = "user_123"
amplitude.setUserId(userId: userId)
Purchasely.userLogin(with: userId)
```

> 🚧 Anonymous users
>
> Purchasely does not sync anonymous users. An Amplitude user without a user ID does not change any attribute.

## 2 - Creating a Client API key

Amplitude authenticates its calls with a Client API key of your Purchasely app.

> 📘 Not the SDK API key
>
> A Client API key is not the API key that you give to the Purchasely SDK when you start it.

1. In the Purchasely Console, go to **Settings > API keys**.
2. In the **Client API keys** section, click **Create API key**.
3. Copy the token. **The Console displays it only once.**

A new key works after 60 seconds at most.

## 3 - Getting the webhook URL

The webhook URL of your app is:

```
https://api.purchasely.io/client/mobile_applications/<app_public_id>/custom_attributes/webhook/amplitude
```

Replace `<app_public_id>` with the Purchasely ID of your application (for example `app_xxxx`).

## 4 - Adding the Webhook destination in Amplitude

1. In Amplitude Data, click **Catalog**, then open the **Destinations** tab.
2. Search for **Webhook** and select **Webhook: Events · User Properties**.
3. Enter a sync name, for example `Purchasely`, then click **Create Sync**.
4. In **Webhook URL**, enter the webhook URL of step 3.
5. Keep the preset `Content-Type: application/json` header. Add this custom header:

| Header name     | Header value           |
| :-------------- | :--------------------- |
| `Authorization` | `Bearer YOUR_API_KEY`  |

6. Turn off **Send Events**. Purchasely does not read the events.
7. Turn on **Send Users**, select the custom template, and paste the template of step 5.
8. Set **Status** to **Enabled**, then click **Save**.

## 5 - Writing the user template

The template converts the Amplitude user into a Purchasely call. List in `attributes` each user property that you want in Purchasely.

```text
<#setting time_zone="UTC">
<#setting datetime_format="yyyy-MM-dd HH:mm:ss.S">
<#assign props = input.user_properties!{}>
{
  "identifier_type": "user_id",
  "users": [
    {
      "id": "${(input.user_id!"")?json_string}",
      <#if input.event_time??>"time": ${input.event_time?datetime?long?c},</#if>
      "attributes": {
        "loyalty_tier": <#if props.loyalty_tier??>"${props.loyalty_tier?string?json_string}"<#else>null</#if>,
        "churn_risk": <#if props.churn_risk?? && props.churn_risk?is_number>${props.churn_risk?c}<#else>null</#if>
      }
    }
  ]
}
```

In this example:

* `loyalty_tier` is a text property. `?json_string` escapes the quotes and the special characters of the value.
* `churn_risk` is a number property. `?c` writes the number without a thousands separator.
* **A property that the user does not have gives `null`.** `null` removes the attribute in Purchasely. When you unset a property in Amplitude, Purchasely thus removes it at the next call.
* `time` is the time of the Amplitude event, in Unix milliseconds. Purchasely uses it to keep the most recent value of each attribute. See [Order of the updates](#order-of-the-updates).

> 🚧 Send only the properties that you need
>
> Do not send all the Amplitude user properties. A user has 100 attributes at most, and a value has 1,024 bytes of JSON at most. Send only the properties that you use in your Audiences.

## 6 - Declaring the attributes in the Console

Purchasely stores the attributes that it receives, but an Audience can only use a **declared** attribute.

1. Open the [User Attributes section of the Console](https://console.purchasely.io/user-attributes).
2. The list **Received by the API** shows the keys that Purchasely received from Amplitude.
3. Click **Declare**, check the name and the data type, and save.

See [Declare the attributes in the Console](custom-user-attributes-api#declare-the-attributes-in-the-console) for the data types and the status of a received key.

# How Purchasely processes a call

## The response

The webhook checks only the format of the call, then answers. It checks the API key and the attributes later, in the background.

**Response** `202 Accepted`:

```json
{
  "status": "accepted",
  "batch_id": "6f1c2b8e-3d4a-4e5f-9a7b-1c2d3e4f5a6b"
}
```

> 🚧 `202` means "accepted for processing"
>
> A `202` does not mean that the API key is valid or that Purchasely applied the attributes. A call with an unknown API key, or an account without the add-on, also receives a `202`.
>
> When you contact support about a call, give its `batch_id`.

## Data freshness

Purchasely stores the new attributes about 2 minutes after the call. The app can then take up to 15 minutes to apply them, as with the [Custom User Attributes API](custom-user-attributes-api#cache).

## Order of the updates

Purchasely keeps the most recent value of each attribute, by the `time` of the call:

* A call with an older `time` than the stored value does not change it. Calls can arrive out of order, for example after an Amplitude retry.
* A call without `time` uses the time when Purchasely received it.
* A call to the [Custom User Attributes API](custom-user-attributes-api) uses the time of the import. It wins over an older Amplitude call.

## Rules for the attributes

The rules of the [Custom User Attributes API](custom-user-attributes-api#limits) apply to each attribute:

* Only the keys that you send change. The other attributes of the user stay as they are.
* `null` removes an attribute.
* Purchasely skips a key that is not valid, a value over 1,024 bytes, or a key over the limit of 100 attributes per user. It applies the other keys of the call.
* Purchasely skips a user whose `id` is missing or empty.

# Limits

| Item                        | Limit                                            |
| :-------------------------- | :----------------------------------------------- |
| Requests                    | 600 per minute per API key                       |
| Request body                | 512 KB                                           |
| Users per request           | 100                                              |
| Attributes per user         | 100                                              |
| Size of a value             | 1,024 bytes of JSON                              |
| Attribute key               | 255 characters at most. It starts with a letter, then letters, digits, `_` or `-` |

# Error handling

The errors have this format:

```json
{
  "error": "Rate limit"
}
```

| HTTP Status | Error                                         | Description                                                      |
| :---------- | :-------------------------------------------- | :--------------------------------------------------------------- |
| `400`       | `Missing API key`                             | The `Authorization` header is missing or is not `Bearer <key>`   |
| `400`       | `Body is not JSON`                            | The body is not valid JSON. Check the template                   |
| `400`       | `users is required`                           | `users` is missing, is not an array, or is empty                 |
| `413`       | `Body over 512 KB` or `Over 100 users`        | The request is too large                                         |
| `429`       | `Rate limit`                                  | More than 600 requests in one minute for this API key            |
| `503`       | `Try again`                                   | A temporary error. Send the call again                           |

Amplitude retries a failed call 9 times over 4 hours.

# Troubleshooting

## The attributes do not show in the Console

1. Check that the **Status** of the Amplitude destination is **Enabled**, and that **Send Users** is on.
2. Check the API key: a Client API key, not the SDK API key. Purchasely answers `202` to an unknown key and then ignores the call.
3. Check that the Extended Targeting add-on is enabled on your account.
4. Wait 2 minutes after the call, then open **Received by the API** again.

If the attributes still do not show, contact support with the `batch_id` of a `202` response.
