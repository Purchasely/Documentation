---
title: full mode
excerpt: This section describes how to process transactions in full mode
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
      slug: entitlements-management
      title: Entitlements management
---
# General principles

In `full` mode, the Purchasely SDK automatically launches the native in-app purchase flow when a user clicks on a purchase button and automatically handles the transaction.

In other words, you have nothing to do to manage the transaction and associated receipt, the SDK manages everything.

The only thing you will have to do is to update the entitlements once you have the confirmation that the purchase has been processed.

# Implementation

After [displaying a placement](screens-display), you get the `result` of the user action on the paywall.

* `Cancelled`: User did not purchase a plan
* `Restored`: User restored a previous purchased plan
* `Purchased`: User purchased a plan and the transaction was properly processed

You also have as a second argument the `plan` bought by the user, it is set to `nil` if no purchase was made.

```swift
PLYPresentationBuilder.forPlacementId("my_placement_id")
    .contentId("my_content_id")
    .onDismissed { outcome in
        switch outcome.purchaseResult {
        case .purchased:
            print("User purchased: \(outcome.plan?.name)")
            // update entitlements to unlock the access to the contents
        case .restored:
            print("User restored his purchases")
            // update entitlements to unlock the access to the contents
        case .cancelled:
            break
        @unknown default:
            break
        }
    }
    .build()
    .display(completion: nil)
```
```kotlin
PLYPresentation {
    placementId("onboarding")
    onCloseRequested {
        //TODO remove view from layout hierarchy
    }
}.preload { presentation, error ->
    if (error != null || presentation == null) return@preload

    val paywallView = presentation.buildView(context) { outcome ->
        when(outcome.purchaseResult) {
            PLYPurchaseResult.PURCHASED -> Log.d("Purchasely", "User purchased ${outcome.plan?.name}")
            PLYPurchaseResult.CANCELLED -> Log.d("Purchasely", "User cancelled purchased")
            PLYPurchaseResult.RESTORED -> Log.d("Purchasely", "User restored ${outcome.plan?.name}")
            null -> {}
        }
    }

    //TODO add paywallView to layout hierarchy
}
```
```javascript React Native
try {
  const outcome = await Purchasely.presentation
    .placement('onboarding')
    .build()
    .display();

  switch (outcome.purchaseResult) {
    case 'purchased':
    case 'restored':
      if (outcome.plan != null) {
        console.log('User purchased ' + outcome.plan.name);
        // update entitlements to unlock the access to the contents
      }
      break;
    case 'cancelled':
      break;
    default:
      console.log('User dismissed: ' + outcome.closeReason);
      break;
  }
} catch (e) {
  console.error(e);
}
```
```javascript Flutter
try {
  final outcome = await PLYPresentationBuilder.placement('onboarding')
      .build()
      .display(const PLYTransition.fullScreen());

  switch (outcome.purchaseResult) {
    case PLYPurchaseResult.purchased:
      print('User purchased: ${outcome.plan?.name}');
      // update entitlements to unlock the access to the contents
      break;
    case PLYPurchaseResult.restored:
      print('User restored his purchases');
      // update entitlements to unlock the access to the contents
      break;
    case PLYPurchaseResult.cancelled:
      print("User cancelled purchased");
      break;
    case null:
      print("User dismissed: ${outcome.closeReason}");
      break;
  }
} catch (e) {
  print(e);
}
```
```swift Cordova
Purchasely.presentPresentationForPlacement(
	'onboarding', //placementId
	null, //contentId
	true, //fullscreen
	(callback) => {
		if(callback.result == Purchasely.PurchaseResult.PURCHASED) {
			console.log("User purchased " + callback.plan.name);
			// update entitlements to unlock the access to the contents
		} else if(callback.result == Purchasely.PurchaseResult.RESTORED) {
			console.log("User restored his purchases");
			// update entitlements to unlock the access to the contents
		} else if(callback.result == Purchasely.PurchaseResult.CANCELLED) {
			console.log("User cancelled purchased");
		}
	},
	(error) => {
		console.log("Error with purchase : " + error);
	}
);
```
<br />

Once you get the information that the purchase has been processed, you can update the entitlements to unlock the access to the premium contents

<br />

# When a purchase does not complete immediately

The app can close before the end of the purchase, or a parent must approve the payment. In `full` mode, the SDK continues these purchases. You write no code to send them to Purchasely.

<HTMLBlock>{`
<iframe
  src="https://www.purchasely.com/technical-architecture?embed=1#interrupted-purchases"
  title="What happens to an interrupted purchase"
  loading="lazy"
  allowfullscreen
  style="display:block;width:100%;height:510px;border:0;border-radius:16px;margin:0 0 24px;">
</iframe>
`}</HTMLBlock>

| Case | What the SDK does | What the user does |
| :-- | :-- | :-- |
| The app closes after the payment, before the SDK sends the purchase | On iOS, [StoreKit gives the transaction again](https://developer.apple.com/documentation/storekit/transaction/updates) when the app starts, and the SDK sends it. On Android, the SDK asks Google Play for the purchases when the app starts and, from SDK 6.3.0, when it comes back to the foreground. Then it sends the purchases that are not complete. | Opens the app again |
| The payment needs an approval (Ask to Buy, bank approval) | On iOS, the SDK sends the event `IN_APP_DEFERRED` and shows a waiting screen. On Android, the purchase [stays pending in Google Play](https://developer.android.com/google/play/billing/integrate#pending). After the approval, the SDK sends the purchase. If the app is closed at this time, it sends the purchase at the next start. | Waits for the approval |
| The content is still locked after a payment | When the user taps **Restore**, the SDK reads the purchases of the store account and sends them. | Taps **Restore**, with the store account that paid |

In these cases, the purchase can complete after the Screen closes. Do not use only the result of the Screen to unlock the content:

* In your app, use the [subscription status listener](subscription-status-listener) (SDK 6.3.0 and later). It tells your app when the user has an active subscription.
* On your server, use the `ACTIVATE` event of the [webhook](backend-entitlements).

> 🚧 Google Play: the user must open the app within three days
>
> Google Play refunds and revokes a purchase that is not acknowledged [within three days](https://developer.android.com/google/play/billing/lifecycle/subscriptions). In `full` mode, Purchasely acknowledges the purchase after the app sends it.
