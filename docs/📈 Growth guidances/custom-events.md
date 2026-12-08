---
title: Custom Events
excerpt: >-
  Declare your own business events in the Console, send them from your app or
  from a Screen, trigger campaigns with them and measure them as KPIs.
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
  pages:
    - type: basic
      slug: campaign-configuration
      title: Campaign configuration
---
<Callout icon="📘" theme="info">
  ### Availability

  Custom Events are available from version **6.2.0** of the Purchasely SDK on **iOS**, **Android**, **React Native**, **Flutter** and **Cordova**. An older SDK sends no Custom Event and ignores the campaigns and the Screen actions that use them.
</Callout>

<Callout icon="📘" theme="info">
  ### Extended Targeting add-on

  Custom Events are part of the **Extended Targeting** add-on. The add-on contains three features:

  * **Custom Events** (this page): your app tells the SDK what users do. In the Console, you decide which actions display a Screen or a Flow, for which Audience and how often. A Custom Event can also be the Success KPI of a campaign or of an A/B test.
  * [Custom Audiences](custom-audiences-api): the user segments you already have in your CRM or your CDP, synchronized with Purchasely through an API or a cohort sync. You target them like any other Audience, in Placements, Campaigns, Flows and A/B tests.
  * [Server Custom User Attributes](custom-user-attributes-api): the values that only your server, your CRM or your CDP knows, for example a churn score or a loyalty tier. You send them through an API and you use them in your Audiences.

  If the add-on is not enabled on your account, open **Targeting > Custom Events** in the Console and click **Request access**, or contact your Purchasely account manager.
</Callout>

A Custom Event is a business event of your app, for example `ARTICLE_READ`, `ARTICLE_SHARED` or `CHECKOUT_STARTED`. With Custom Events, you can:

* **Trigger a campaign at the right moment**: when a user completes the onboarding, taps a locked feature or reads a third article.
* **Change a rule without an app release**: once your app sends its events, you pick the trigger, the Audience and the capping in the Console.
* **Target more precisely**: filter a trigger on the properties of the event, like `category = sport`, and build Audiences on how many times and how recently a user triggered an event.
* **Measure the event** as the Success KPI of a campaign or of an A/B test.
* **Send the event from a Screen** with the **Emit event** action, without app code.

This page uses one example from start to end: a news app sends `ARTICLE_READ` when the user reads an article, and `ARTICLE_SHARED` when the user shares it.

# 1. Declare the event properties

A property is a value that an event sends, for example the id of the article. You declare a property **once for the app**. Then you link it to each event that sends it. Two events can use the same property.

Open **Targeting > Custom Events** in the [Purchasely Console](https://console.purchasely.io) and select the **Properties** tab.

1. Type the name of the property.
2. Select its type: `string`, `int`, `float`, `bool`, `date` or `array of strings`.
3. Click **Add**.<br />

   <Image src="https://files.readme.io/e7fcf7633fc440a3f5985ca849a993ed8ff919e80509be6b10dc0d1f167bc58e-2-property-types.png" align="center" caption="The Properties tab, with the list of property types" border={true} />


The **Events** column shows the events that use each property. In this example, `category` is shared by `ARTICLE_READ` and `ARTICLE_SHARED`.<br />


<Image src="https://files.readme.io/1a76baf82d6321fe61a876731bfd33c3353b64189f382ee0b554373b5b4bd3ff-6-properties-tab.png" align="center" caption="The Properties tab: category is linked to two events" border={true} />


<Callout icon="🚧" theme="warn">
  ### A change to a property applies to every event

  A property is shared by all the events of the app. When you rename, retype or delete a property in the **Properties** tab, the change applies to every event that uses it.
</Callout>

# 2. Create the event

In **Targeting > Custom Events**, click **New Custom Event**.

1. Type the **Name** of the event. Use the exact name that your app sends. The SDK compares names exactly, case and spaces included: `ARTICLE_READ` and `article_read` are two different events.
2. Optionally, click the color button to select the color of the event in the Console, and add **Tags** to sort your events.
3. In **Event properties**, select **Link an existing property...** to add a property that you declared before.
4. Click **Create**.<br />

   <Image src="https://files.readme.io/a8725d1904c613ab99907d9f034c1c77073b219be0198cbd5eac6a4423045dd8-4-link-property.png" align="center" caption="Link an existing property to the event" border={true} />



<Image src="https://files.readme.io/2a4f27429d1ab67b6fe68e94f3a82ae7d9296a7667dd440f8a4f892a63d7fe70-3-new-event.png" align="center" caption="The ARTICLE_READ event with three linked properties" border={true} />


You can also create a new property directly in the event dialog: type its name, select its type and click **Add**. The Console marks it **new**, and adds it to the **Properties** tab when you save the event. In this example, `ARTICLE_SHARED` reuses `category` and creates `share_channel`.


<Image src="https://files.readme.io/ded71327c760a104ffd2c2b0655d179380304a70a151dd177abde4570778d6d9-5-new-property-in-event.png" align="center" caption="ARTICLE_SHARED reuses category and creates share_channel" border={true} />


The **Events** tab shows one card for each event.


<Image src="https://files.readme.io/cce1054f1c60439c28d35188a3b7b027425502400a80c3ac93a2b23aa1426465-1-events-list.png" align="center" caption="The Events tab with the ARTICLE_READ and ARTICLE_SHARED cards" border={true} />


<Callout icon="🚧" theme="warn">
  ### Only declared events are sent

  The SDK sends only the event names that are declared in the Console. It ignores an event that is not declared, without an error. A typo in the name in your app code makes the event silent.
</Callout>

# 3. Send the event from your app

Call `emit` when the action occurs in your app. Send the properties that you declared for the event:

```swift Swift
Purchasely.emit(name: "ARTICLE_READ", properties: [
    "article_id": 42,
    "category": "sport",
    "is_premium": true
])
```
```objectivec Objective-C
[Purchasely emitWithName:@"ARTICLE_READ"
              properties:@{@"article_id": @42, @"category": @"sport", @"is_premium": @YES}];
```
```kotlin Kotlin
Purchasely.emit("ARTICLE_READ", mapOf(
    "article_id" to 42,
    "category" to "sport",
    "is_premium" to true
))
```
```java Java
Map<String, Object> properties = new HashMap<>();
properties.put("article_id", 42);
properties.put("category", "sport");
properties.put("is_premium", true);
Purchasely.emit("ARTICLE_READ", properties);
```
```typescript React Native
Purchasely.emit('ARTICLE_READ', {
  article_id: 42,
  category: 'sport',
  is_premium: true,
});
```
```dart Flutter
await Purchasely.emit('ARTICLE_READ', {
  'article_id': 42,
  'category': 'sport',
  'is_premium': true,
});
```
```javascript Cordova
Purchasely.emit('ARTICLE_READ', {
  article_id: 42,
  category: 'sport',
  is_premium: true
});
```

The native call returns immediately and never throws. You can call `emit` before `start()`.

On Cordova, you can give a `success` callback and an `error` callback as the third and fourth arguments. Both are optional.

## Properties

* The name and the property keys are sent as given: no case change and no trim.
* Supported types are numbers, booleans, strings, dates and lists of strings. On Android: `Int`, `Long`, `Float`, `Double`, `Boolean`, `String`, `Date` and a list of `String`.
* Dates are sent as ISO 8601 strings. On React Native, Flutter and Cordova, pass a date as an ISO 8601 string. On Flutter, a `DateTime` or any value that the platform channel cannot encode makes the call fail.
* On React Native, Flutter and Cordova, the bridge checks no property type. The backend casts each value to the type that you declare in the Console.
* On iOS and Android, the SDK drops a value that it cannot send, such as `NaN` or a custom object, and logs a warning. It sends the rest of the event normally. This does not apply to Flutter: see the previous bullets.

## What the event carries

Each event carries your [custom user attributes](custom-user-attributes) and the built-in attributes, as they were at the moment of the call.

## Consent

When the user refuses the `analytics` [data processing purpose](privacy-settings), the SDK sends no new Custom Events.

## Separate from the SDK events

Custom Events have their own queue and their own retries. They never reach your `PLYEventDelegate` (iOS), your `EventListener` (Android) or the event listener of your React Native, Flutter or Cordova app. The [UI/SDK events](ui-sdk-events-list) of Purchasely keep their content and their delivery.

<Callout icon="⚠️" theme="warn">
  ### Android: exhaustive `when` on `PLYEvent`

  `PLYEvent` has a new internal subclass for Custom Events. If your Kotlin code uses `when (event)` on `PLYEvent` without an `else` branch, add an `else` branch.
</Callout>

# 4. Trigger a campaign with the event

There are two ways to start:

* On the card of the event, in **Targeting > Custom Events**, click **Map with a new campaign**. The Console opens a new campaign with the event already selected as the trigger.
* In a [campaign](campaign-configuration), turn on the **When** section and select the event in **Trigger**.

The **Trigger** list contains `APP_STARTED`, the SDK events that can be triggers, and your Custom Events. You can select more than one event: the campaign starts when one of them fires.


<Image src="https://files.readme.io/d9dc079c05662566b1079f7d6b4a2317faec5423a492ac3bc70b50e8428b5a8f-7-campaign-trigger-list.png" align="center" caption="The Trigger list of a campaign, with ARTICLE_READ selected" border={true} />


## Filter on the properties

Under **Filters**, click **Filter on properties** to start the campaign only when the properties of the event match. Each condition has a **Property**, an **Operation** and, for most operations, a value.

* Click **AND/OR** to add a condition to the group, then select **AND** or **OR** between the conditions.
* Click **Add condition group** to add a group of conditions.

In this example, the campaign starts when the user reads a premium article of the `sport` category:


<Image src="https://files.readme.io/bbd19683bb64386006aaeb03b1d40bd545778c56784b1fdcf493099dd2fde7e4-8-campaign-trigger-filters.png" align="center" caption="Filters: is_premium is true AND category equals to sport" border={true} />


The operations depend on the type of the property:

| Type     | Operations                                                                                                                     |
| :------- | :----------------------------------------------------------------------------------------------------------------------------- |
| `string` | equals to, is different from, contains, starts with, ends with, is one of                                                      |
| `int`    | equals to, is different from, is greater than, is greater than or equal to, is less than, is less than or equal to, is between |
| `bool`   | is true, is false, is true or not set, is false or not set                                                                     |

## Rules of the trigger

The same rules as for an `APP_STARTED` trigger apply:

* The start and end dates of the campaign
* The frequency cap, the impression cap and the exposure window
* The `campaigns` data processing purpose
* [`allowCampaigns`](campaigns-implementation): when it is `false`, the SDK keeps the campaign until your app sets it to `true` again

A Custom Event never opens the campaigns of a Purchasely event that has the same name.

# 5. Send the event from a Screen

The **Emit event** [action](action-types#emit-event) of the Screen Composer sends one of your Custom Events when the user taps a component. You do not need app code for this action.

1. In the Screen Composer, select the component, for example a button.
2. In **On tap > Action**, select **Emit event**.


> ❗️ TODO Nico
>
> Image to replace: this capture still shows the former name **Track event**. New capture needed once the Console shows **Emit event**.

<Image src="https://files.readme.io/15200e381c4a1626c677a1fd91b8350522374da4d2dc5f4c6ebc91b9a54d543e-9-action-list.png" align="center" caption="The Emit event action in the Action list" border={true} />


3. In **Custom event**, select the event.


> ❗️ TODO Nico
>
> Image to replace: this capture still shows the former name **Track event**. New capture needed once the Console shows **Emit event**.

<Image src="https://files.readme.io/878b5d1d7097049916182e5498a825a39268ed457e517a09336fd26cc088b5c6-10-select-custom-event.png" align="center" caption="Select the custom event of the Emit event action" border={true} />


4. Optionally, select a **Second action**, for example **Close/Back**.


> ❗️ TODO Nico
>
> Image to replace: this capture still shows the former name **Track event**. New capture needed once the Console shows **Emit event**.

<Image src="https://files.readme.io/3326eb19ae01f4d5cfac0cb5a5abe0cb0d411a7c2259de0641d70092e8120a6a-11-track-event-action.png" align="center" caption="A Learn More button that sends ARTICLE_READ and then closes the Screen" border={true} />


<br />The event carries the context of the Screen: presentation, placement, audience, A/B test and variant, campaign, and flow and step. You do not set property values in the action.

* Your app cannot intercept this action.
* This action never blocks the actions next to it. A button that tracks an event and then purchases still closes the paywall after the purchase.
* An SDK older than 6.2 ignores this action and sends nothing.

# 6. Measure the event as a Success KPI

A Custom Event can be the **Success KPI** of a [Campaign](campaigns): the metric that tells whether the campaign works. When the campaign runs an [A/B test](ab-tests), the Success KPI decides the winner.

1. Open **Campaigns** and create a campaign.
2. In the section **2 · Success KPI**, select **Custom event**.
3. Select the event in the list. In this example, the campaign is measured on the articles viewed.

<Image src="https://files.readme.io/b1485bd7c6eeec10acffb96875da3d50127587bf98f0d07c1ef364d271cb9973-image.png" border={true} />

What the Console counts depends on the campaign:

* **With an A/B test**: for the control and for each variant, the users who sent the event while the test runs. Each variant gets its probability to beat the control. See [Identifying your A/B test winner](ab-test-results).
* **Without an A/B test**: the events sent within the [attribution window](campaign-configuration#attribution-window) of the campaign.

<Callout icon="🚧" theme="warn">
  ### SDK versions

  Sending a Custom Event needs SDK 6.2.0 or later. Measuring it as a Success KPI needs a more recent SDK:

  * **With an A/B test**: SDK 6.3 or later. Users on earlier versions are left out of the test.
  * **Without an A/B test**: SDK 6.3.1 or later. On earlier versions, users still get the campaign, but the event is not counted.
</Callout>

The other settings of the campaign are described in [Campaign configuration](campaign-configuration) and in [Configuring an A/B test](ab-test-configuration).

# 7. Best practices with more than one analytics tool

Most apps send the same events to more than one tool, for example [Google Analytics for Firebase](google-analytics-for-firebase), [Amplitude](amplitude), [Piano Analytics](piano-analytics) and Purchasely. These rules keep the events correct in all the tools.

## Send each event from one place

Put all the tracking calls in one class of your app. Your screens call this class, and this class sends the event to each tool. Do not put `Purchasely.emit` calls directly in your screens.

```swift Swift
enum AppEvent {
    static let articleRead = "ARTICLE_READ"
    static let articleShared = "ARTICLE_SHARED"
}

enum Tracker {
    static func track(_ name: String, _ properties: [String: Any] = [:]) {
        // Firebase, Amplitude, Piano: call each SDK here
        Purchasely.emit(name: name, properties: properties)
    }
}

Tracker.track(AppEvent.articleRead, ["article_id": 42, "category": "sport"])
```
```kotlin Kotlin
object AppEvent {
    const val ARTICLE_READ = "ARTICLE_READ"
    const val ARTICLE_SHARED = "ARTICLE_SHARED"
}

object Tracker {
    fun track(name: String, properties: Map<String, Any> = emptyMap()) {
        // Firebase, Amplitude, Piano: call each SDK here
        Purchasely.emit(name, properties)
    }
}

Tracker.track(AppEvent.ARTICLE_READ, mapOf("article_id" to 42, "category" to "sport"))
```

With one class, a new tool needs one change only, and no screen forgets a tool.

## Use one list of event names

* Keep the event names as constants, as in the previous example. Purchasely ignores an event name that is not declared, without an error, so a typo makes the event silent.
* Select names that all your tools accept. For example, a Firebase event name has a maximum of 40 characters, contains only letters, digits and `_`, starts with a letter, and does not start with `firebase_`, `google_` or `ga_`. `ARTICLE_READ` is correct in Firebase and in Purchasely.
* If a tool needs a different name, change the name for this tool in the tracking class only. Keep one name in your app code.

## Use the same properties in all the tools

* Use the same property keys and the same types in all the tools. In Purchasely, the types must agree with the types that you declare in the Console.
* Send dates as ISO 8601 strings.
* Do not send personal data, such as an email address or a name, in the properties.

## Declare in Purchasely only the events that you use

Declare in the Console only the events that you need for a campaign trigger, a trigger filter or a Success KPI. The tracking class can send all the events to Purchasely: the SDK sends only the declared events and ignores the other events.

Do not send a Purchasely SDK event again with `emit`. The **Trigger** list of a campaign already contains the SDK events that can be triggers.

## Identify the user in all the tools at the same time

* Call `Purchasely.userLogin` and `Purchasely.userLogout` at the same time as the login and logout calls of your other tools. Refer to [Identifying users](user-identification).
* Set the same user attributes in all the tools.
* Give the ids of the other tools to Purchasely, for example the Firebase app instance id or the Amplitude device id. Purchasely then attaches its server events to the same user in these tools. Each integration page gives the attribute to set.

## Apply the same consent to all the tools

Keep one consent choice in your app, and apply it to all the tools. When the user refuses analytics, revoke the `analytics` purpose in Purchasely with `revokeDataProcessingConsent` (refer to [Privacy settings](privacy-settings)), and stop the other tools too. Without the `analytics` purpose, Purchasely sends no Custom Event.

## Count each event one time only

The same action can reach your analytics tool by more than one path:

* Your tracking class (your own events)
* The Purchasely [UI/SDK events](ui-sdk-events-list) that your event lisj'atener sends to your tool
* The Purchasely [server events](server-events) that an integration sends to your tool, for example a purchase or a renewal

For each event, use one path only. For example, if Purchasely sends the purchase server events to Amplitude, do not also send a purchase event to Amplitude from your app.

## Know the limit of the Emit event action

The **Emit event** action of a Screen sends the event to Purchasely only. Your app receives no signal: the action does not go to your action interceptor or to your event listener. If you also need this event in another tool, send it from your app with your tracking class, not with this action.

<br />