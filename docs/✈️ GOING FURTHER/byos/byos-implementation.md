---
title: BYOS - Implementation guide
excerpt: >-
  This page provides a comprehensive overview of the implementation of Custom
  Screens into your app and includes general functioning and code snippet both
  inside and outside of a Flow
deprecated: false
hidden: false
metadata:
  robots: index
---
> 🚧 Requirements
>
> BYOS requires the use of the `display()` method to show In-App Experiences, and this SDK version or later:
>
> * iOS (Swift) and Android (Kotlin): **5.6** ([changelog](/changelog/56))
> * React Native and Flutter: **6.4.0**
>
> BYOS is not available on Cordova. The code on these pages is for SDK v6. If you are still on 5.x, see the [v5 → v6 migration guides](migrating-from-sdk-5-to-6).

# How It Works

BYOS relies on a simple handover mechanism between the Purchasely SDK and your application.
The process is always the same — whether the Screen is used inside a Flow, as part of a Paywall A/B test, or displayed as a standalone Screen.

## General functioning

Here’s the general lifecycle of a Custom Screen:

1. The app requests a Screen from the SDK using the usual fetch method.
2. If the retrieved Screen is a Custom Screen, the SDK does not render it and triggers a callback with:
   * the Screen ID
   * the list of connections (exit points)
3. The app generates the corresponding native view controller and returns it to the SDK, which displays it using Purchasely's navigation layer (modal, push, drawer, full screen, etc).
4. While the Custom Screen is visible, the app manages all user interactions and business logic (e.g., text inputs, sign-in flow, validation, API calls)
5. When the user completes the step, the app calls the SDK’s execute method with the selected connection, indicating what should happen next

**Inside a Flow:** the same handover mechanism applies, with three differences — (1) in step 1, the SDK requests the *next* screen in the Flow's sequence rather than an arbitrary fetch; (2) in step 3, the Custom Screen is displayed using the Flow's configured transition instead of a generic modal/push/drawer; (3) in step 5, calling the execute method resumes the Flow, advancing it to the next mapped step for the selected connection.

<br />

# Implementation Guidelines

The steps below are for Swift and Kotlin. For the other SDKs, see [React Native](#react-native) and [Flutter](#flutter).

To integrate a Custom Screen using BYOS, you must implement three components on the app side:

### 1. Implement the Custom Screen Delegate (iOS) / Provider (Android)

Your app must implement the SDK delegate or provider that is called whenever a Custom Screen is retrieved.
This callback gives you the `PLYPresentation`containing:

* the Screen ID
* the list of connections (exit points)

```swift
// In v6 PLYPresentation is a protocol, not a class,
// and the screen identifier is `screenId` (it was `id` in v5)
@objc public protocol PLYPresentation: NSObjectProtocol {
  var screenId: String { get }
  var language: String { get }
  var placementId: String? { get }
  var audienceId: String? { get }
  var abTestId: String? { get }
  var abTestVariantId: String? { get }
  var campaignId: String? { get }
  var flowId: String? { get }
  var type: PLYPresentationType { get }
  var metadata: PLYPresentationMetadata? { get }
  var isFlow: Bool { get }

  // ...

  var connections: Set<PLYConnection> { get }
}

/**
 * Represents a connection in a presentation that defines navigation or action paths.
 * Connections allow custom screens to trigger actions such as navigating to other screens,
 * completing flows, or executing other configured behaviors.
 */
@objc public class PLYConnection: NSObject, Identifiable {
    /// Your Connection's ID, as set in the console
    @objc public var id: String {
        _connection.id
    }
}

/**
 * Used to provide a UIViewController for a given Custom Screen presentation when the SDK is to display a Custom Screen
 */
@objc public protocol PLYCustomScreenViewControllerDelegate {
    /**
     * Called when the Purchasely SDK is attempting to display a Custom Screen
     * - Parameter presentation: the Custom Screen's presentation
     *
     * - Returns: a `UIViewController` or `nil` if no view should be displayed or the SDK should fall back to the `PLYCustomScreenViewDelegate`
     */
    @objc func viewController(for presentation: PLYPresentation) -> UIViewController?
}

/**
 * Used to provide a SwiftUI View for a given Custom Screen presentation when the SDK is to display a Custom Screen
 */
public protocol PLYCustomScreenViewDelegate {
    associatedtype Content: View
    /**
     * Called when the Purchasely SDK is attempting to display a Custom Screen
     * - Parameter presentation: the Custom Screen's presentation
     *
     * - Returns: a SwiftUI `View` or `EmptyView` if no view should be displayed
     */
    @ViewBuilder func view(for presentation: PLYPresentation) -> Content
}
```
```kotlin

/**
 * Represents a custom screen that can be displayed within a Purchasely flow.
 *
 * Clients can provide either a View or a Fragment implementation when responding
 * to custom screen requests via [PLYCustomScreenProvider].
 */
sealed class PLYCustomScreen {
    /**
     * A custom screen backed by an Android View.
     * @property view The Android View to display
     */
    data class View(val view: android.view.View) : PLYCustomScreen()

    /**
     * A custom screen backed by an Android Fragment.
     * @property fragment The Android Fragment to display
     */
    data class Fragment(val fragment: androidx.fragment.app.Fragment) : PLYCustomScreen()
}


/**
 * Interface for providing custom screens within Purchasely flows.
 *
 * Clients should implement this interface and register it via
 * [Purchasely.setCustomScreenProvider] to provide their own UI for specific presentations.
 *
 * When a presentation is marked as client-controlled (type == CLIENT), the SDK will
 * invoke [onCustomScreenRequested] to obtain the custom screen implementation.
 */
interface PLYCustomScreenProvider {
    /**
     * Called when the SDK needs a custom screen for the given presentation.
     */
    fun onCustomScreenRequested(presentation: PLYPresentation): PLYCustomScreen?
}

```

**Implementation examples:**

Based on the Screen ID, your delegate / provider should instantiate the corresponding native UI (Swift/Kotlin) and return it to the SDK, which inserts it into Purchasely’s navigation layer.

```swift
// SwiftUI

public class CustomScreenViewDelegate: PLYCustomScreenViewDelegate {
    
    @ViewBuilder public func view(for presentation: PLYPresentation) -> some View {
        switch presentation.screenId {
        case "login":
            VStack {
                Spacer()
                Text("Hello Purchasely!")
                Spacer()
                Button(action: {
                }, label: {
                    Text("Login")
                        .font(.largeTitle)
                        .padding()
                })
            }
        default:
            EmptyView()
        }
    }
}


// UIKit
public class MyCustomScreenViewControllerDelegate: PLYCustomScreenViewControllerDelegate {
    public func viewController(for presentation: PLYPresentation) -> UIViewController? {
        switch presentation.screenId {
        case "login":
            LoginViewController()
        default:
            nil
        }
    }
}
```
```kotlin
class CustomScreenProvider(private val context: Context) : PLYCustomScreenProvider {

    override fun onCustomScreenRequested(presentation: PLYPresentation): PLYCustomScreen? {
        return when(presentation.screenId) {
            "login" -> {
                // Custom Login View
                PLYCustomScreen.View(yourCustomLoginView) 
                
                // Or Custom Login Fragment
                // PLYCustomScreen.Fragment(yourCustomLoginFragment())
                
            }
            else -> {
                return null
            }
        }
    }
}
```

### 2. Provide the delegate / provider to the SDK

Based on the Screen ID, your app should instantiate the corresponding native UI (Swift/Kotlin/RN/Flutter).
You then return that view controller to the SDK, which inserts it into Purchasely’s navigation layer.

```swift
/**
 * Sets the Custom Screen UIKit delegate.
 *
 * - Parameters:
 * - delegate: An instance conforming to the `PLYCustomScreenViewControllerDelegate` protocol
 *
 * - Note: should be called after the SDK has started.
 * - Note:
 * Both a UIKit and SwiftUI Custom Screen delegate can be set.
 * If set, the UIKit Custom Screen delegate will be called first. If it does not return a UIViewController, the SDK will fall back to the SwiftUI Custom Screen delegate.
 * Should the SwiftUI Custom Screen delegate not be set or return an EmptyView, the view will be closed.
 */
class Purchasely.setCustomScreenViewControllerDelegate(_:)

/**
* Clears the UIKit Custom Screen delegate.
*/
class Purchasely.removeCustomScreenViewControllerDelegate()

/**
 * Sets the Custom Screen SwiftUI delegate.
 *
 * - Parameters:
 * - delegate: An instance conforming to the `PLYCustomScreenViewDelegate` protocol
 *
 * - Note: should be called after the SDK has started.
 * - Note:
 * Both a UIKit and SwiftUI Custom Screen delegate can be set.
 * If set, the UIKit Custom Screen delegate will be called first. If it does not return a UIViewController, the SDK will fall back to the SwiftUI Custom Screen delegate.
 * Should the SwiftUI Custom Screen delegate not be set or return an EmptyView, the view will be closed.
 */
class Purchasely.setCustomScreenViewDelegate(_:)

/**
 * Clears the SwiftUI Custom Screen delegate.
 */
class Purchasely.removeCustomScreenViewDelegate()
```
```kotlin
    /**
     * Sets a custom screen provider to handle presentations marked as client-controlled.
     *
     * Use this method to provide your own UI implementations for specific presentations
     * within flows. When the SDK encounters a presentation with type CLIENT, it will
     * invoke the provider's onCustomScreenRequested method.
     *
     * This should typically be set during application initialization, before any
     * presentations are displayed.
     */
    fun Purchasely.setCustomScreenProvider(provider: PLYCustomScreenProvider?)
```

**Usage example:**

```swift
let customScreenDelegate = CustomScreenViewDelegate()
Purchasely.setCustomScreenViewDelegate(customScreenDelegate)
```
```kotlin
val customScreenProvider = CustomScreenProvider()
Purchasely.setCustomScreenProvider(customScreenProvider)

// OR using anonymous object implementation
Purchasely.setCustomScreenProvider(
    object : PLYCustomScreenProvider {
        override fun onCustomScreenRequested(presentation: PLYPresentation): PLYCustomScreen? {
            return when(presentation.screenId) {
                "login" -> {
                    // Custom Login View
                    PLYCustomScreen.View(yourCustomLoginView)

                    // Or Custom Login Fragment
                    // PLYCustomScreen.Fragment(yourCustomLoginFragment())

                }
                else -> {
                    return null
                }
            }
        }
    }
)
```

<br />

### 3. Resume execution by calling the SDK

When the user completes the Custom Screen, call the presentation's`executeConnection()` method with the chosen connection.

This tells Purchasely what to do next (continue a Flow, trigger an action, etc.).

```swift
/**
 * Notifies the presentation a Connection should be executed.
 * Call this method with the matching connection when a user performs an action on your Custom Screen
 * - Parameter connection: The `PLYConnection` object representing the connection. If nil, will fall back to the presentation's default connection.
 *
 * Calling this method may trigger UI updates or other side effects related to the connection.
 */
PLYPresentation.executeConnection(_:)
```
```kotlin
/**
 * Executes actions of the provided connection.
 * If no connection is provided, it will execute the default connection's actions if any.
 */
fun PLYPresentation.execute(connection: PLYConnection? = null) 
```

Standalone usage example

```swift
let loginConnection = presentation.connections.first(where: { $0.id == "login" })
presentation.executeConnection(loginConnection)
```
```kotlin
val connection = presentation.connections.firstOrNull { it.id == "login" }
presentation.execute(connection)
```

**Delegate usage example:**

```swift
// SwiftUI

public class CustomScreenViewDelegate: PLYCustomScreenViewDelegate {
    
    @ViewBuilder public func view(for presentation: PLYPresentation) -> some View {
        switch presentation.screenId {
        case "login":
            VStack {
                Spacer()
                Text("Hello Purchasely!")
                Spacer()
                Button(action: {
                    presentation.executeConnection(presentation.connections.first(where: { $0.id == "login" } ))
                }, label: {
                    Text("Login")
                        .font(.largeTitle)
                        .padding()
                })
            }
        default:
            EmptyView()
        }
    }
}


// UIKit
public class MyCustomScreenViewControllerDelegate: PLYCustomScreenViewControllerDelegate {
    public func viewController(for presentation: PLYPresentation) -> UIViewController? {
        switch presentation.screenId {
        case "login":
            LoginViewController()
        default:
            nil
        }
    }
}
```
```kotlin
Purchasely.setCustomScreenProvider(
    object : PLYCustomScreenProvider {
        override fun onCustomScreenRequested(presentation: PLYPresentation): PLYCustomScreen? {
            return when(presentation.screenId) {
                "login" -> {
                    // Find connection
                    val connection = presentation.connections.firstOrNull { it.id == "login" }

                    // Custom Login View
                    val yourCustomLoginView = TextView(context).apply {
                        text = "This is a dummy custom login view. Click to execute login connection."
                        setOnClickListener {
                            connection?.let {
                                // Execute connection on click
                                presentation.execute(it)
                            }
                        }
                    }

                    // Return your custom screen as a View
                    PLYCustomScreen.View(yourCustomLoginView)
                    
                    // OR return custom screen as a Fragment
                    //PLYCustomScreen.Fragment(YourCustomFragment())

                }
                else -> {
                    return null
                }
            }
        }
    }
)
```

In the context of a Flow, calling this method will take the user to the next step in the Flow - the one associated with the connection.

**Delegate usage example in the context of a Flow**:

1. Calling `executeConnection(email)` will take the user to the email checking screen - which is another Custom Screen

   <Image align="center" border={true} src="https://files.readme.io/497f65ee3b2d20cb33e4b6494ee66eccde496f3185f974a67632015a4aeb1995-custom_screen_6.gif" className="border" />
2. For social connections, the process is managed by the the app through the Custom Screen `sign_in_screen` view controller. Once the user has completed the social connection, calling `executeConnection(social_connection_successful)` will take the user to the final screen of the Flow, bypassing the email validation process.

   <Image align="center" border={true} src="https://files.readme.io/7e2eea5bfb7a0f7f0d4a2398ccb8fdbe31350a21696d5f46f4c8a6892c35cf22-custom_screen_7.gif" className="border" />

### Outside of a Flow

Outside of Flow, calling the method `executeConnection()` will trigger the action associated with the connection passed in parameter (Purchase, Open Screen, Open Placement, Deeplink, Close, Close all etc...)

<br />

## Synchronizing Purchases

If a purchase is performed within a Custom Screen, your app must call the SDK’s `synchronize()` method.
This allows the SDK to retrieve the latest receipt and extract the purchase information.

```swift
Purchasely.synchronize()
```
```kotlin
Purchasely.synchronize()
```

This is particularly important in A/B or A/A test scenarios, where accurate purchase tracking is required to attribute conversions correctly.

<br />

## Tracking of the Custom Screens

When a Flow is displayed by the SDK, Custom Screens are automatically tracked just like any other Purchasely Screen. Each time a Custom Screen appears, the SDK emits a `PRESENTATION_DISPLAYED` event containing the Screen ID (in the `displayed_presentation` property). This allows you to analyze user paths, visualize transitions, and measure drop-off at every step of the Flow.

User interactions inside Custom Screens are not tracked by the SDK, since these screens are fully controlled by your app. If you need additional interaction analytics, you should instrument them directly within your client-side code.

<br />

# React Native

The SDK shows one React component of your app for every Custom Screen. The component reads the Screen ID and renders the correct screen.

1. Register the component with `AppRegistry`, in `index.js`:

   ```javascript
   AppRegistry.registerComponent('PurchaselyCustomScreen', () => PurchaselyCustomScreen);
   ```
2. Give its name to the SDK, after `start()`:

   ```typescript
   await Purchasely.setCustomScreenProvider({ componentName: 'PurchaselyCustomScreen' });
   ```
3. Write the component. The `usePurchaselyCustomScreen` hook gives the presentation and the functions to leave the screen:

   ```tsx
   import { type PLYCustomScreenProps, usePurchaselyCustomScreen } from 'react-native-purchasely';

   export default function PurchaselyCustomScreen(props: PLYCustomScreenProps) {
     const { presentation, executeConnection, close } = usePurchaselyCustomScreen(props);

     switch (presentation.screenId) {
       case 'login':
         return <LoginScreen onSuccess={() => executeConnection('login')} onCancel={close} />;
       default:
         return null;
     }
   }
   ```

`presentation.connections` gives the ids of the connections. `executeConnection()` with no id runs the default connection. To remove the component, call `Purchasely.removeCustomScreenProvider()`.

On iOS, your app delegate must be a subclass of `RCTAppDelegate`, or have a `reactNativeFactory` property (the template of React Native 0.79 and later, and Expo). If not, the SDK does not show the Custom Screen and logs a warning.

<br />

# Flutter

The SDK runs a Dart function of your app, called an entrypoint, for every Custom Screen. The function reads the Screen ID and builds the correct widget.

1. Declare the entrypoint at the top level of `lib/main.dart`:

   ```dart
   @pragma('vm:entry-point')
   void purchaselyCustomScreen(List<String> args) {
     Purchasely.runCustomScreen(args, (context, presentation) {
       switch (presentation.screenId) {
         case 'login':
           return LoginScreen(presentation: presentation);
         default:
           return const SizedBox.shrink();
       }
     });
   }
   ```
2. Register it, after `start()`:

   ```dart
   await Purchasely.setCustomScreenProvider();
   ```
3. When the user completes the screen, run the connection:

   ```dart
   presentation.executeConnection('login');
   ```

The widget is the root of its own Flutter app: wrap it in a `MaterialApp`, with your theme and your localizations.

`presentation.connections` gives the ids of the connections. `executeConnection()` with no id runs the default connection. To remove the entrypoint, call `Purchasely.removeCustomScreenProvider()`.

If the entrypoint has another name or is in another file, give both to the SDK: `Purchasely.setCustomScreenProvider(entrypoint: 'myScreen', libraryUri: 'package:my_app/screens.dart')`.

> 🚧 The entrypoint shares no Dart state with your app
>
> The SDK runs the entrypoint in its own Flutter engine. Your global variables, your providers and your singletons have their initial value there. The entrypoint can use your plugins and call the `Purchasely` methods, for example `Purchasely.userLogin`. The listeners that you set on `Purchasely` stay in your app.
>
> On Android, this engine has no `Activity`. A plugin that needs one, for example an image picker, does not work in a Custom Screen.

<br />

# Limits on React Native and Flutter

* On iOS, `back()` closes the whole Flow. To go back one step, use a connection that goes back.
* Outside of a Flow, on Android, `close()` does not close the Custom Screen: use `back()`. On iOS, `display()` does not complete after `close()`.
* A Custom Screen does not show in an inline `PLYPresentationView`.
