---
title: Using Placements to display Screens & Paywalls
excerpt: >-
  How a Placement selects what each user sees, how to show nothing with None,
  and how to call a Placement from your application
deprecated: false
hidden: false
metadata:
  title: ''
  description: >-
    Placements are a core feature of the Purchasely platform, allowing for easy
    implementation of screens, audiences, and A/B tests. They can be called from
    the application code and displayed automatically, with the option to disable
    them for specific audiences or screens.
  robots: index
next:
  description: ''
---
# Overview

<PlacementOverview />

<br />

A Placement connects your app and the Purchasely Console:

* **Your app** calls the Placement with its ID, at one moment of the user journey.
* **The Console** sets what each user sees at this moment: a Screen, a [Flow](flows), or [nothing](#show-nothing-none).

```mermaid
flowchart LR
  A["Your app<br/>calls the Placement"] --> B["Purchasely<br/>selects the experience<br/>for this user"]
  B --> C["A Screen"]
  B --> D["A Flow"]
  B --> E["Nothing<br/>None"]
```

After your app calls a Placement, you can change its Screen, its [audiences](audiences), its [A/B tests](ab-tests) and its [campaigns](campaign-configuration) in the Console. You do not change your code, and you do not release a new version of your app.

## Example with the New Yorker application

The New Yorker app displays paywalls at many moments of the user journey.

<Image align="center" className="border" border={true} src="https://files.readme.io/84f38f1-Paywalls_image.avif" />

<br />

<Image align="center" className="border" border={true} src="https://files.readme.io/6c9ba6f-Paywalls_presentation.avif" />

This app needs 5 Placements, one for each moment:

* App launch
* Nav bar
* Magazine issue
* Toaster
* Settings

<br />

# What each user sees

In the Console, each row of a Placement associates an audience with a Screen, a Flow or None. The last row applies to all the other users. Its name is **Everyone else**, or **Everyone** when the Placement has no audience.

When your app calls the Placement, Purchasely selects one experience in this order:

```mermaid
flowchart TD
  A["Your app calls the Placement"] --> B{"Does a campaign<br/>apply to this user?"}
  B -->|"Yes"| C["The experience<br/>of the campaign"]
  B -->|"No"| D{"Does the user match<br/>an audience?"}
  D -->|"Yes"| E["The experience of the first<br/>audience that matches"]
  D -->|"No"| F["The experience of<br/>Everyone else"]
```

1. **Campaigns.** A [campaign](campaign-configuration) that runs on this Placement has priority over the rows of the Placement.
2. **Audiences.** Purchasely reads the audiences from the top (priority 1) to the bottom. Only the first audience that matches the user applies.
3. **Everyone else.** This row applies when no audience matches the user.

If an [A/B test](ab-tests) runs on the row that applies, the user sees a variant of the A/B test and not the Screen of the row.

## Example: one Placement, four users

The diagram below shows a Placement with the ID `onboarding`. Its first audience, Subscribers, is set to None. Its second audience, Hikers, has its own Screen. Select a user to see which row applies. In step 3, **Priority**, the user is in the two audiences: change their order to see the other result. In the next steps, set a row to None, or change a Screen in the Console.

<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#placements"
  title="Which Screen each user sees"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

| User | Row that applies | Result |
| :-- | :-- | :-- |
| A hiker without a subscription | Hikers | The Screen of the hikers |
| A subscriber | Subscribers, set to None | Nothing |
| A new user | **Everyone else**, because no audience matches | The Screen of **Everyone else** |
| A hiker with a subscription (step 3) | Subscribers, because this row is above Hikers | Nothing. If you put Hikers first, this user sees the Screen of the hikers |

<br />

# Show nothing: None

Set a row to **None** to display no Screen to its users. Your app continues to call the Placement, and Purchasely answers that there is nothing to display. The Console shows an orange **NONE** badge on this row.

| Your goal | Audience row | Everyone else |
| :-- | :-- | :-- |
| Do not show a paywall to your subscribers | Subscribers: **None** | Your paywall |
| Show an offer to one audience only | This audience: your offer | **None** |
| Turn off the Placement for all users | Remove the audiences, or set each one to **None** | **None** |

A Placement that you create without a Screen or a Flow is also set to None.

## Set an audience to None

1. In the Console, open **Placements** and find your Placement.
2. Click **Customize for an Audience** and select the audience. If the audience is already in the Placement, open the menu of its row and click **Edit**.
3. In **In-app experience**, open the list of Screens and select **None**, at the top of the list.
4. If the Console shows **Next**, click it and set the priority of the audience.
5. Click **Publish**.

## Set Everyone else to None

1. Open the menu of the **Everyone else** (or **Everyone**) row and click **Edit**.
2. In **Default screen or flow**, open the list and select **None**.
3. Click **Save**.

> 🚧 None is different from an audience that you remove
>
> * **None**: Purchasely stops at this row. The users of this audience see nothing.
> * **Audience removed**: Purchasely reads the next rows. The users of this audience can see the Screen of a different audience, or the Screen of **Everyone else**.

## What your app receives

When the user gets None, Purchasely returns a presentation of the type `deactivated`. This is not an error.

```mermaid
flowchart TD
  A["Your app calls the Placement"] --> B{"Type of the<br/>presentation"}
  B -->|"normal, fallback"| C["The Screen or<br/>the Flow opens"]
  B -->|"deactivated"| D["Nothing opens"]
  B -->|"client"| E["Your own Screen"]
  C --> F["The user closes it"]
  E --> F
  D --> G["Your app continues"]
  F --> G
```

| Your app uses | Result with None |
| :-- | :-- |
| `display()` | Nothing opens and there is no error. If you set `onDismissed`, it receives an outcome without a purchase. |
| `preload()` | You receive a presentation of the type `deactivated`. |
| A [deeplink](#deeplinks) to the Placement | Nothing opens. |

> 📘 SDK version
>
> `display()` has this behavior from SDK 6.3.0. With an older version, call `preload()` and do not call `display()` when the type is `deactivated`.

**If the Placement protects a premium feature**, no Screen does not mean that the user has access. Read the type of the presentation, then decide in your app if the user can continue.

```swift Swift
PLYPresentationBuilder
    .forPlacementId("<<default_placement>>")
    .build()
    .preload { presentation, error in
        guard let presentation = presentation, error == nil else {
            // No network or error: show your own paywall, or continue
            return
        }

        // With None, display() opens nothing
        presentation.display(from: self)

        if presentation.type == .deactivated {
            // The user sees no Screen: continue the flow of your app
        }
    }
```
```kotlin Kotlin
PLYPresentation {
  placementId("<<default_placement>>")
}.preload { presentation, error ->
  if (error != null || presentation == null) {
    // No network or error: show your own paywall, or continue
    return@preload
  }

  // With None, display() opens nothing
  presentation.display(context)

  if (presentation.type == PLYPresentationType.DEACTIVATED) {
    // The user sees no Screen: continue the flow of your app
  }
}
```
```typescript React Native
try {
  const request = Purchasely.presentation.placement('<<default_placement>>').build();
  const presentation = await request.preload();

  // With None, display() opens nothing
  await request.display();

  if (presentation.type === PLYPresentationType.DEACTIVATED) {
    // The user sees no Screen: continue the flow of your app
  }
} catch (e) {
  // No network or error: show your own paywall, or continue
}
```
```dart Flutter
try {
  final request = PLYPresentationBuilder.placement('<<default_placement>>').build();
  final presentation = await request.preload();

  // With None, display() opens nothing
  await request.display();

  if (presentation.type == PLYPresentationType.deactivated) {
    // The user sees no Screen: continue the flow of your app
  }
} catch (e) {
  // No network or error: show your own paywall, or continue
}
```
```javascript Cordova
try {
  const request = Purchasely.presentation.placement('<<default_placement>>').build();
  const presentation = await request.preload();

  // With None, display() opens nothing
  await request.display();

  if (presentation.type === Purchasely.PresentationType.deactivated) {
    // The user sees no Screen: continue the flow of your app
  }
} catch (e) {
  // No network or error: show your own paywall, or continue
}
```

Call `display()` also when the type is `deactivated`. When a [campaign with an A/B test](campaigns-implementation) gives None to the user, this call tells Purchasely that the user reached this step. If you show the Screen in an inline view, refer to [Inline view of a deactivated presentation](campaigns-implementation#inline-view-of-a-deactivated-presentation).

<br />

# Implementation

| Method | Use it to |
| :-- | :-- |
| [Direct call](#direct-call) | Load and open the Screen with one call. |
| [Pre-fetching](pre-fetching) | Load the Screen before the user needs it, then open it without a delay. |
| [Nested view](nesting-views) | Show the Screen inside one of your own screens. |
| [Deeplinks](#deeplinks) | Open the Placement from a push notification, an email or an SMS. |

## Direct call

The SDK loads the Screen of the Placement, then opens it.

```swift Swift
PLYPresentationBuilder
    .forPlacementId("<<default_placement>>")
    .build()
    .display(completion: nil)
```
```kotlin Kotlin
PLYPresentation {
  placementId("<<default_placement>>")
}.display(context) { outcome ->
  // The Screen is closed, or the Placement is set to None
}
```
```typescript React Native
await Purchasely.presentation
    .placement('<<default_placement>>')
    .build()
    .display();
```
```dart Flutter
await PLYPresentationBuilder.placement('<<default_placement>>').build().display();
```
```javascript Cordova
await Purchasely.presentation
    .placement('<<default_placement>>')
    .build()
    .display();
```

To know if the user purchased, restored or closed the Screen, refer to [Handling the presentation result](handling-presentation-result).

## Deeplinks

A deeplink can open a Placement if your app has the [related implementation](deeplinks-management). Copy the deeplink of a Placement from the **Placements** section of the Console. It has this format:

`yourapp://ply/placements/{placement_id}`

<Image align="center" className="border" border={true} src="https://files.readme.io/6f2715c-SCR-20240620-papo.png" />

<br />

# Good to know

* **Do not change the ID of a Placement that a published version of your app uses.** If the ID that your app calls does not exist in the Console, Purchasely answers with the default Placement of your app.
* **The Screen comes from the network.** With a direct call, the Screen opens after the server answers. To prevent this delay, use [pre-fetching](pre-fetching).
* **Without a network, the SDK returns an error and shows nothing.** Refer to [No network: show your own paywall](paywall-fallbacks#no-network-show-your-own-paywall).
