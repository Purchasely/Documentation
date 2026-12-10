---
title: SDK initialization
excerpt: How to start Purchasely SDKs and all necessary parameters
deprecated: false
hidden: false
metadata:
  robots: index
next:
  description: >-
    You can look at how to use deeplinks with Purchasely or skip directly to
    displaying screens
  pages:
    - slug: deeplinks-management
      title: Deeplinks management
      type: basic
    - slug: screens-display
      title: Screens display
      type: basic
---
# Start

<Callout icon="🤖" theme="okay">
  ### Let your AI assistant start the SDK

  Install the [Purchasely CLI](cli) and its Purchasely skills. Your AI coding assistant then writes the SDK start code for your platform, with the recommended parameters, for example the running mode. Run the `purchasely-integrate` skill (`/purchasely:integrate` in Claude Code). To check an existing initialization, run the `purchasely-review` skill.
</Callout>

<SDKInitializationAdvice />

<Callout icon="🚧" theme="warn">
  ### Major change in v6 — default running mode is now `observer`

  In SDK v5 the default running mode was **Full** (Purchasely handles and validates purchases).
  In **SDK v6 the default is&#x20;**`observer` (Purchasely only observes transactions, without processing them).

  This change is **silent** — your code keeps compiling. If you want Purchasely to handle the
  purchase flow and validate receipts, you **must** now set the mode explicitly:
  `.runningMode(.full)` on iOS, `.runningMode(PLYRunningMode.Full)` on Android.

  See the [v6 migration guide](migrating-from-sdk-5-to-6) for details.
</Callout>

```swift Swift
import Purchasely

func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplicationLaunchOptionsKey: Any]?) -> Bool {
    Purchasely
        .apiKey("<<X-API-KEY>>")
        .appUserId(nil) // optional if you already know your user id
        .logLevel(.debug)
        .start { error in
            print(error == nil)
        }
	return true
}
```
```kotlin
import android.app.Application
import io.purchasely.ext.Purchasely
import io.purchasely.ext.PLYRunningMode
import io.purchasely.google.GoogleStore

class YourApplication: Application() {

    override fun onCreate() {
        super.onCreate()

        // ── Recommended — Kotlin DSL: configures AND starts the SDK in one call ──
        Purchasely {
            context(applicationContext)
            apiKey("<<X-API-KEY>>")
            userId(null) // optional if you already know your user id
            onInitialized { error ->
                if (error == null) {
                    // Purchasely setup is complete
                }
            }
        }

        // ── Alternative — fluent Builder (same behavior; the only form for Java) ──
        Purchasely.Builder(applicationContext)
            .apiKey("<<X-API-KEY>>")
            .userId(null)
            .stores(listOf(GoogleStore()))
            .runningMode(PLYRunningMode.Full)
            .build()
            .start { error ->
                if (error == null) {
                    // Purchasely setup is complete
                }
            }
    }
}

```
```typescript ReactNative
import Purchasely from 'react-native-purchasely';

// Everything is optional except apiKey
// Example with default values
try {
    const configured = await Purchasely.builder('<<X-API-KEY>>')
        .appUserId(null)        // if you know your user id, set it here
        .logLevel('error')      // set to 'debug' in development mode to see logs
        .start();
} catch (e) {
     console.log("Purchasely SDK not configured properly");
}
```
```typescript Flutter
// Everything is optional except apiKey
// Example with default values
final bool configured = await Purchasely.apiKey('<<X-API-KEY>>')
    .logLevel(PLYLogLevel.error) // set to debug in development mode to see logs
    .appUserId(null) // set a user id if you have one
    .start();

if (!configured) {
        print('Purchasely SDK not configured');
        return;
}
```
```javascript Cordova
/**
* @params String apiKey
* @params StringArray stores : may be Google, Amazon and Huawei
* @params String userId
* @params Purchasley.LogLevel logLevel
* @params Purchasely.RunningMode runningMode
**/
Purchasely.start(
    '<<X-API-KEY>>',
    ['Google'],
    false, // false for StoreKit 2 (recommended), true for StoreKit 1
    null, // user id of user
    Purchasely.LogLevel.DEBUG,
    Purchasely.RunningMode.full, // ⚠️ v6 default is Observer — set .full to handle purchases
    (isConfigured) => {},
    (error) => console.error(error)
);
```

<br />

[More details on the SDK running modes.](running-modes)

<Callout icon="📘" theme="info">
  ### This call is mandatory

  Ensure that `Purchasely.start()` is **the first method executed** by your application.<br />This process does not block the main thread, allowing you to call other SDK methods immediately after invoking this method.
</Callout>

<br />

## API Key

The API Key serves as a confidential identifier, enabling your application to authenticate with Purchasely. It's crucial to securely store this key within your application and ensure it is never disclosed publicly.

You can find your API Key in the section [App settings / Backend & SDK configuration](https://console.purchasely.io/settings?step=backend-sdk) of the Purchasely Console and copy it by clicking on the Copy button.


<Image src="https://files.readme.io/92ea305-image.png" align="center" border={true} />


<br />

## User identification

<UserType />

## Callback on initialization

You can provide a callback method when you start the SDK. It will be automatically called when the SDK has finished initializing.

You can display a screen without waiting the SDK to be fully initialized.

The callback returns a single value:

* `error`: `nil` when the SDK was initialized successfully and the configuration is correct. If it is not `nil`, you can still use Purchasely SDK, and it indicates the specific error that occurred.
