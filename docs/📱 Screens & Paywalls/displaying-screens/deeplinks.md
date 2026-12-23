---
title: Using deeplinks to display Screens
excerpt: This section provides details on how to display Screens using deeplinks
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
<AboutPurchaselyDeeplinks />

<WhatArePurchaselyDeeplinksUsedFor />

<DeeplinkImplementation />

# Supported deeplinks to create automations

Purchasely SDK supports the deeplink format with `app_scheme://ply` where *app\_scheme* is the application scheme you have declared to open deeplinks.\
On Android only, the SDK also supports universal links like `https://www.myapp.com/ply`

## Presentation / Screen

You can open a product presentation directly to the user with the default presentation or a specific one used for a specific purpose / promotion.

⚠️ This kind of push requires users opt-in (see App Store Review Guidelines - 4.5.4).

Open a screen directly\
`app_scheme://ply/presentations/PRESENTATION_ID`

Open your default screen\
`app_scheme://ply/presentations`

Open a placement\
`app_scheme://ply/placements/PLACEMENT_ID`

Open your default placement (Android only)\
`app_scheme://ply/placements`

## Update billing

This deeplink will open the App Store / Play Store setttings for the user to updates its credit card after a payment error.

`app_scheme://ply/update_billing`

## Restore purchases

This deeplink restores the purchases of the user, as the **Restore** button of a paywall does.

`app_scheme://ply/restore`

> 📘 Availability
>
> SDK 6.3.0 and later, on iOS and Android. The deeplink works in [full mode](full-mode) only. In [observer mode](observer-mode), the SDK ignores it.

When the restore finds a subscription, the [subscription status listener](subscription-status-listener) receives a change with the reason `RESTORED`.

# Be notified of purchase from a deeplink paywall

Usually when a paywall / screen is instantiated by the app, a closure is called back to inform the app of what has happened with the paywall . However, when a deeplink is called, as you don't instantiate the paywall yourself, no closure will be called.

You can retrieve the result of the user action in a paywall opened with a deeplink by setting a `DefaultPresentationResultHandler`. This only works in [full mode](full-mode). In [observer mode](observer-mode), when your action interceptor returns a success result, the SDK automatically synchronizes the transaction after a purchase, and after a restore on Android only. On iOS, call `Purchasely.synchronize()` yourself [after a restore](process-transactions-with-paywall-action-interceptor#restore).

```swift Swift
Purchasely.setDefaultPresentationDismissHandler { outcome in
    switch outcome.purchaseResult {
        case .purchased:
            break
        case .restored:
            break
        case .cancelled:
            break
        case .none:
            break
        @unknown default:
				    break
    }
}
```
```kotlin Kotlin
Purchasely.setDefaultPresentationDismissHandler { outcome ->
    /* You can set a callback to know when your user purchased a product */
    when(outcome.purchaseResult) {
        PLYPurchaseResult.PURCHASED -> Log.d("Purchasely", "Purchased ${outcome.plan}")
        PLYPurchaseResult.CANCELLED ->  Log.d("Purchasely", "Cancelled purchase of ${outcome.plan}")
        PLYPurchaseResult.RESTORED -> Log.d("Purchasely", "Restored ${outcome.plan}")
        null -> {}
    }
}
```
```javascript React Native
Purchasely.setDefaultPresentationDismissHandler((outcome) => {
  console.log('Presentation View Result : ' + outcome.purchaseResult);

  if (outcome.plan != null) {
    console.log('Plan Vendor ID : ' + outcome.plan.vendorId);
    console.log('Plan Name : ' + outcome.plan.name);
  }
});
```
```java Flutter
PLYPresentationBuilder.defaultSource()
    .onDismissed((outcome) {
      print('Presentation View Result : ${outcome.purchaseResult}');

      if (outcome.plan != null) {
        print('Plan : ${outcome.plan}');
      }
    })
    .build()
    .display();
```
```swift Cordova
Purchasely.setDefaultPresentationDismissHandler((result) => {
	console.log("Presentation View Result: " + result.result);

	if (result.plan != null) {
		console.log("Plan Vendor ID: " + result.plan.vendorId);
		console.log("Plan Name:  " + result.plan.name);
	}
});
```
> 📘 Keep in mind
>
> The callback `PLYProductViewControllerResult`(iOS) / `ProductViewResultListener`(Android) is optional, you can set to null if you do not need it. You can override it when you display a presentation directly.

# Override the display of deeplinks

You can display the Purchasely deeplink for a Screen or Placement yourself if you want to control it entirely from your application. This only works on native iOS and Android frameworks at the moment

[Learn more](ui-handler-deeplinks)
