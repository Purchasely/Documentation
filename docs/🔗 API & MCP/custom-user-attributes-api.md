---
title: Custom User Attributes API
excerpt: >-
  Set user attributes from your server, your CRM, your CDP, or your analytics
  tool, and use them to target your Audiences
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
<Callout icon="📘" theme="info">
  ### Extended Targeting add-on

  The Custom User Attributes API is part of the **Extended Targeting** add-on. The add-on contains three features:

  * **Server Custom User Attributes** (this page): the values that only your server, your CRM or your CDP knows, for example a churn score or a loyalty tier. You send them through an API and you use them in your Audiences.
  * [Custom Audiences](custom-audiences-api): the user segments you already have in your CRM or your CDP, synchronized with Purchasely through an API or a cohort sync. You target them like any other Audience, in Placements, Campaigns, Flows and A/B tests.
  * [Custom Events](custom-events): your app tells the SDK what users do. In the Console, you decide which actions display a Screen or a Flow, for which Audience and how often. A Custom Event can also be the Success KPI of a campaign or of an A/B test.

  To set Custom User Attributes from your app with the SDK is part of the base plan. See [Custom User Attributes Implementation](custom-user-attributes-implementation).

  To enable the add-on on your account, contact your Purchasely account manager or support.
</Callout>

> 📘 Before you start — how to integrate the Custom User Attributes API
>
> The Custom User Attributes API is a server-to-server API. A system on your side must call it. There are three possible paths:
>
> 1. **By your CDP / CRM / analytics vendor**, so the integration is available in the tool you already use. Some vendors can use their existing "Custom Integration" or webhook capability. Others need a dedicated development on their side.
> 2. **By you directly**, typically from your backend or your data warehouse, when you prefer to keep control of the synchronization.
> 3. **Via a middleware** (fallback): a small service that reads the attributes in your tools and sends them to the Purchasely API.
>
> **Existing integrations:**
>
> * ✅ Amplitude ([setup guide](amplitude-user-attributes-sync))

# Benefits

Your app sets most Custom User Attributes with the SDK. But some values exist only outside the app:

* a churn risk score that your data team computes,
* a lifetime value or a loyalty tier stored in your CRM,
* a segment or a propensity score built in your CDP,
* a status that your backend owns, for example a web subscription or a B2B contract.

With the Custom User Attributes API, your systems send these values to Purchasely for each user. You then use them in your <Glossary>Audience</Glossary>s, exactly like the attributes that the SDK sets.

* **No app release.** The API does not change your app. It works with every version of the Purchasely SDK.
* **Any source.** A CDP, a CRM, an analytics tool, a data warehouse or your own backend can call the API.
* **Typed targeting.** You declare a data type for each attribute, then you use conditions such as `churn_risk > 0.8` or `loyalty_tier is "gold"`.

For example, you can send a `churn_risk` score every night and show a retention offer to the users whose score is above `0.8`.

***

# How it works

<Image src="https://files.readme.io/fa9699d71c5c37e3f915dba87747598eb710493d5d24023e2f6d4c060016a0d6-image.png" border={true} />

1. Your CDP, your CRM, your analytics tool or your backend sends the attributes of your users to the Custom User Attributes API.
2. Purchasely stores the attributes of each user.
3. In the Console, you declare each attribute: its key, its data type and the source **Server**.
4. You use the attribute in the conditions of an <Glossary>Audience</Glossary>, and you target this Audience in your <Glossary>Placement</Glossary>s, Campaigns, Flows and A/B tests.
5. When your app requests a Screen, Purchasely reads the server attributes of the user, evaluates the Audiences and returns the Screen for this user.

### SDK attributes vs server attributes

|                            | SDK attribute           | Server attribute                                               |
| :------------------------- | :---------------------- | :------------------------------------------------------------- |
| Who sets the value         | Your app, with the SDK  | Your server or your tools, with the Custom User Attributes API |
| Plan                       | Base plan               | Extended Targeting add-on                                      |
| Use in Audiences           | Yes                     | Yes                                                            |
| Value available in the app | Yes                     | No                                                             |

> 📘 A server attribute is for targeting only
>
> Purchasely never sends the value of a server attribute to the app. You cannot show a server attribute in the text of a Screen, and the SDK does not attach it to its events.

# Prerequisites

### Feature access

The Custom User Attributes API is part of the **Extended Targeting** add-on. Without it, the endpoints of this page return `403 FEATURE_NOT_ENABLED`.

Contact your Purchasely account manager or support to get the pricing and access.

### API Key

The API uses the same **Client API keys** as the [Custom Audiences API](custom-audiences-api#api-key). You create and manage the keys in the Purchasely Console:

1. Navigate to **Settings > Client API Keys** in your app
2. Click **Create API Key** and give it a name
3. Copy the token. **The Console displays it only once.**

<Image src="https://files.readme.io/913ccc6f4de987343f131b3ca581147fca67c0e8fdf56194c8760e1b1755020e-image.png" border={true} />

Include the token in the `Authorization` header of every request:

```
Authorization: Bearer YOUR_API_KEY
```

> 🚧 Keep your API key secret
>
> The API key gives full access to the Client API of your app. Never expose it in client-side code or in a public repository.

# Implementation

### Base URL

```
https://api.purchasely.io/client/mobile_applications/{app_id}
```

Replace `{app_id}` with the Purchasely ID of your application (for example `app_xxxx`). You can read it in the URL of your browser when you open the Purchasely Console.

<Image src="https://files.readme.io/d4c1e4d94571557f3a14c8064f5f96a7b0c901ba2937c2b814fe6f165753436d-image.png" border={true} />

### Rate limits

The Client API accepts **60 requests per minute** per API key. A request above this limit receives a `429 Too Many Requests` response.

The maximum size of a request body is **10 MB**. One request can carry the attributes of many users.

## Set user attributes

Sets, updates or removes attributes for one or more users.

```
POST /client/mobile_applications/{app_id}/users/attributes
```

**Request body:**

```json
{
  "identifier_type": "user_id",
  "users": [
    {
      "id": "user_123",
      "attributes": {
        "churn_risk": 0.85,
        "ltv": 42.5,
        "loyalty_tier": "gold",
        "is_web_subscriber": true,
        "renewal_date": "2027-01-15T00:00:00Z",
        "favorite_teams": ["psg", "om"],
        "legacy_score": null
      }
    },
    {
      "id": "user_456",
      "attributes": {
        "churn_risk": 0.12
      }
    }
  ]
}
```

| Parameter            | Type             | Required | Description                                                                                 |
| -------------------- | ---------------- | -------- | ------------------------------------------------------------------------------------------- |
| `identifier_type`    | string           | No       | The type of user identifier. One of: `user_id`, `anonymous_id`. Defaults to `user_id`       |
| `users`              | array of objects | Yes      | The users to update. It must contain at least one user                                      |
| `users[].id`         | string           | Yes      | The identifier of the user, of the type given in `identifier_type`                          |
| `users[].attributes` | object           | Yes      | The attributes to set, as key and value pairs. A `null` value removes the attribute         |

The API applies these rules:

* **Only the keys that you send change.** The other attributes of the user stay as they are. You do not have to send the full profile of a user each time.
* **`null` removes an attribute.** In the example above, the call removes `legacy_score` from `user_123`.
* **Any key and any JSON value is accepted.** You do not have to declare an attribute in the Console before you send it. But you must declare it before you use it in an Audience. See [Declare the attributes in the Console](#declare-the-attributes-in-the-console).
* **The same user twice in one call:** the last occurrence wins, key by key.

**Response** `202 Accepted`:

```json
{
  "import": {
    "id": "uaimp_xxxx",
    "identifier_type": "user_id",
    "status": "pending",
    "result": null,
    "created_at": "2026-12-08T10:00:00Z",
    "updated_at": "2026-12-08T10:00:00Z"
  }
}
```

The import is **asynchronous**. The API answers `202 Accepted` immediately and applies the changes in the background.

> 📘 Imports run in the order of the calls
>
> Purchasely applies the imports of an app one after the other, in the order in which it received them. You do not have to wait for the end of an import before you send the next call: every valid call receives a `202 Accepted`.

## Get the status of an import

Returns an import by the `id` that the previous call returned.

```
GET /client/mobile_applications/{app_id}/user_attribute_imports/{import_id}
```

**Response** `200 OK`:

```json
{
  "import": {
    "id": "uaimp_xxxx",
    "identifier_type": "user_id",
    "status": "completed",
    "result": {
      "processed_count": 2,
      "skipped_count": 1,
      "skipped_keys_count": 1,
      "error_details": [
        "user_789: value of bio is over 1024 bytes",
        "user_123: key 2nd_score is not a valid custom property key"
      ]
    },
    "created_at": "2026-12-08T10:00:00Z",
    "updated_at": "2026-12-08T10:00:04Z"
  }
}
```

| Status       | Description                                                  |
| ------------ | ------------------------------------------------------------ |
| `pending`    | The import waits for its turn                                |
| `processing` | Purchasely applies the import                                |
| `completed`  | The import is applied. Read `result` for the counts          |
| `failed`     | The import failed. Send the call again                       |

When the import is `completed`, `result` contains:

| Field                | Description                                                                             |
| -------------------- | --------------------------------------------------------------------------------------- |
| `processed_count`    | The number of users that the import updated                                             |
| `skipped_count`      | The number of users that the import skipped                                             |
| `skipped_keys_count` | The number of attribute keys that the import skipped. The other keys of the user are applied |
| `error_details`      | The reason of each skip, one line per user or key, at most 1,000 lines                  |

You can read an import for 30 days after its end.

## Limits

| Item                    | Limit                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------- |
| Attributes per user     | 100                                                                                         |
| Size of a value         | 1,024 bytes of JSON                                                                         |
| Attribute key           | 255 characters at most. It starts with a letter, then letters, digits, `_` or `-`           |
| User identifier         | 255 characters at most, not empty, without control characters                               |
| Request body            | 10 MB                                                                                       |
| Requests                | 60 per minute per API key                                                                   |

An import never fails because of one bad user or one bad key:

* The import **skips the user** when its identifier is not valid, when a value is too large or is not valid JSON, or when the user would have more than 100 attributes. The other users of the call are applied.
* The import **skips the key** when the key is not valid. The other keys of the user are applied.

# User identifiers

`identifier_type` tells Purchasely which identifier you send in `users[].id`:

* `user_id`: the identifier that your app gives to the SDK when the user logs in. See [User identification](user-identification).
* `anonymous_id`: the anonymous identifier that the SDK creates for a user who is not logged in.

When your app requests a Screen, Purchasely reads the attributes of **one** identifier:

* If the user is logged in, Purchasely reads the attributes that you set on the `user_id`.
* If the user is not logged in, Purchasely reads the attributes that you set on the `anonymous_id`.

> 🚧 Attributes do not move from the anonymous user to the logged-in user
>
> When a user logs in, Purchasely does not read the attributes of the `anonymous_id` any more. Send the attributes again with the `user_id` if you need them after the login.

# Declare the attributes in the Console

An attribute that you send is stored, but an Audience can only use a **declared** attribute. This is the same rule as for the attributes that the SDK sets.

### Declare a received key

1. Open the [User Attributes section of the Console](https://console.purchasely.io/user-attributes).
2. The list **Received by the API** shows the keys that the API received and that are not declared. For each key, it gives a suggested data type, the number of users who have a value and the date of the last reception.
3. Click **Declare**, check the name and the data type, and save.

You can also click **New user attribute** and set the **Source** field to **Server** before the first call. With this source, your server sets the value with the Client API.

The data types are the same as for the SDK attributes: Bool, Int, Float, String, Date, Array of Strings and Version. See [Managing Custom User Attributes](custom-user-attributes) for the operators of each data type.

### Status of a received key

| Status                    | Meaning                                                                                                                     |
| ------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| Not declared              | The key is not declared. Declare it to use it in Audiences                                                                  |
| Already an SDK attribute  | An attribute with this key exists with the source **SDK**. Audiences read the value of the SDK and ignore the server value  |
| Invalid key               | The Console cannot declare this key                                                                                         |

> 📘 One key, one source
>
> A key is unique in your app. An attribute has one source: **SDK** or **Server**. To use the server value of a key that is already an SDK attribute, edit the attribute and set its source to **Server**. A built-in attribute cannot use a server value.

### With the Management API or the MCP server

You can also declare the attributes without the Console. In the [Management API](management-api) and in the MCP server, the user attribute operations read and write the `source` field (`sdk` or `server`), and one operation lists the keys that the API received.

# Use the attributes in Audiences

A declared server attribute appears in the Audience builder with a **Server** badge. You use it in a condition like any other attribute, and you can mix it with SDK attributes, built-in attributes and [Custom Audiences](custom-audiences-api) in the same Audience.

Purchasely reads each value with the data type that you declared:

* **The value fits the data type:** the condition is evaluated. A number can be a JSON number or a plain decimal string (`42` or `"42"`). A date is an ISO 8601 string, for example `"2027-01-15T00:00:00Z"`.
* **The value does not fit the data type** (for example the text `"abc"` or the number `42.5` for an Int attribute): the condition does not match. This is also true for a negative operator such as "is not".
* **The user has no value for the attribute:** the attribute is empty, as for an SDK attribute that the app never set.

# Cache

When an import is `completed`, the new values can take up to 15 minutes to apply in the app. For test purposes, a Purchasely Console User in debug mode has a latency of 30 seconds.

# Data privacy

Send only the attributes that you need to target your users. Do not send sensitive personal data, such as health data or payment data, as attribute values.

# Error handling

All errors follow this format:

```json
{
  "error": {
    "code": "ERROR_CODE",
    "messages": ["Human-readable description"]
  }
}
```

| HTTP Status | Code                  | Description                                                               |
| ----------- | --------------------- | ------------------------------------------------------------------------- |
| `401`       | `UNAUTHORIZED`        | Missing or invalid API key                                                |
| `403`       | `FORBIDDEN`           | The API key does not have access to this application                      |
| `403`       | `FEATURE_NOT_ENABLED` | The feature is not enabled for this account                               |
| `404`       | `IMPORT_NOT_FOUND`    | No import found with this id                                              |
| `413`       | `PAYLOAD_TOO_LARGE`   | The request body exceeds 10 MB                                            |
| `422`       | `INVALID_PAYLOAD`     | The body is not a JSON object, `identifier_type` is not valid, or `users` is not an array of objects with a string `id` and an object `attributes` |
| `422`       | `EMPTY_PAYLOAD`       | `users` is missing or empty                                               |
| `429`       | -                     | Rate limit exceeded (60 requests per minute)                              |

## Example: full sync workflow

```curl
# 1. Send the attributes of your users
curl -X POST https://api.purchasely.io/client/mobile_applications/app_xxxx/users/attributes \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "identifier_type": "user_id",
    "users": [
      { "id": "uid_001", "attributes": { "churn_risk": 0.85, "loyalty_tier": "gold" } },
      { "id": "uid_002", "attributes": { "churn_risk": 0.12, "loyalty_tier": "silver" } }
    ]
  }'

# 2. Check the status of the import (use the id of the previous answer)
curl https://api.purchasely.io/client/mobile_applications/app_xxxx/user_attribute_imports/uaimp_xxxx \
  -H "Authorization: Bearer YOUR_API_KEY"

# 3. Later, update one attribute and remove another one
curl -X POST https://api.purchasely.io/client/mobile_applications/app_xxxx/users/attributes \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "users": [
      { "id": "uid_001", "attributes": { "churn_risk": 0.40, "loyalty_tier": null } }
    ]
  }'
```

When the attributes are declared in the Console, create an <Glossary>Audience</Glossary> with a condition such as `churn_risk` greater than `0.8`, and associate it with a <Glossary>Placement</Glossary> or a Campaign to display a specific Screen to these users.

<br />