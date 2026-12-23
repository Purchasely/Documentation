---
title: Receive form values in your app
excerpt: >-
  Set the form listener of the SDK to receive all the values of a form when the
  user sends it.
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
  ### Availability

  The form listener is available from version **6.4.0** of the Purchasely SDK on **iOS**, **Android**, **React Native**, **Flutter** and **Cordova**.
</Callout>

When the user sends a [form](building-a-form), the SDK gives all its values to your app in one call. Your app receives:

* `formId`: the id of the form, for example `onboarding_profile`. For a quiz, it is the id of the quiz followed by `_form`, for example `source_form`.
* `values`: one entry for each field that has a value. The key is the name of the field.
* `presentation`: the Screen that sent the form. Several Screens can use the same form id: use it to know which Screen the values come from.

# Set the form listener

Set the listener once, for example when your app starts. The SDK keeps it until you remove it.

```swift Swift
import Purchasely

final class FormHandler: NSObject, PLYFormDelegate {
    func onFormSubmitted(formId: String, values: [String: Any], presentation: PLYPresentation?) {
        guard formId == "onboarding_profile" else { return }
        let firstName = values["first_name"] as? String
        let newsletter = values["newsletter"] as? Bool ?? false
        // Save the profile in your backend
    }
}

let formHandler = FormHandler()
Purchasely.setFormDelegate(formHandler)
```
```kotlin
Purchasely.formListener = object : FormListener {
    override fun onFormSubmitted(formId: String, values: Map<String, Any>, presentation: PLYPresentation?) {
        if (formId != "onboarding_profile") return
        val firstName = values["first_name"] as? String
        val newsletter = values["newsletter"] as? Boolean ?: false
        // Save the profile in your backend
    }
}
```
```java
Purchasely.setFormListener(new FormListener() {
    @Override
    public void onFormSubmitted(@NonNull String formId, @NonNull Map<String, ?> values, @Nullable PLYPresentation presentation) {
        if (!formId.equals("onboarding_profile")) return;
        Object firstName = values.get("first_name");
        Object newsletter = values.get("newsletter");
        // Save the profile in your backend
    }
});
```
```typescript React Native
Purchasely.addFormListener(({ formId, values, presentation }) => {
  if (formId !== 'onboarding_profile') return;
  const firstName = values.first_name as string | undefined;
  const newsletter = (values.newsletter as boolean | undefined) ?? false;
  // Save the profile in your backend
});
```
```dart Flutter
class MyFormListener implements FormListener {
  @override
  void onFormSubmitted(String formId, Map<String, dynamic> values, PLYPresentation? presentation) {
    if (formId != 'onboarding_profile') return;
    final firstName = values['first_name'] as String?;
    final newsletter = values['newsletter'] as bool? ?? false;
    // Save the profile in your backend
  }
}

Purchasely.setFormListener(MyFormListener());
```
```javascript Cordova
Purchasely.addFormListener(
  function (form) {
    if (form.formId !== 'onboarding_profile') return;
    var firstName = form.values.first_name; // undefined when the field is empty
    var newsletter = form.values.newsletter === true;
    // Save the profile in your backend
  },
  function (error) { console.error('Form listener error:', error); }
);
```

## Remove the form listener

```swift Swift
Purchasely.setFormDelegate(nil)
```
```kotlin
Purchasely.formListener = null
```
```java
Purchasely.setFormListener(null);
```
```typescript React Native
Purchasely.removeFormListener();
```
```dart Flutter
Purchasely.clearFormListener();
```
```javascript Cordova
Purchasely.removeFormListener();
```

* On iOS, the SDK keeps a strong reference to the delegate until you remove it.
* On React Native, you can add several listeners. `addFormListener` returns a subscription: `subscription.remove()` removes this listener, and `removeFormListener()` removes all of them. On the other platforms, a new listener replaces the previous one.

# The values

| Field | Type of the value |
| :-- | :-- |
| [Text field](text-fields) | The text, without the spaces at the start and at the end (`String`). |
| [Switch](switches) | `true` or `false` (a Boolean). With custom values in **States and values**, the text of the value (`String`). |
| [Radio buttons](radio-buttons) | The value of the selected picker (`String`). The values `true` and `false` arrive as Booleans. |
| Quiz with one answer | The value of the selected answer (`String`). |
| Quiz with several answers | The values of the selected answers, in the order of the selection, as a list of `String`. It is a list also when the user selected one answer. |

A field gives **no entry** when:

* it is a text field that the user left empty;
* the user selected nothing;
* it is a text field that a [conditional visibility](conditional-visibility) hides.

Example, for the form `onboarding_profile`:

```json
{
  "first_name": "Alex",
  "email": "alex@example.com",
  "newsletter": true,
  "gender": "male"
}
```

# When the SDK calls the listener

The SDK calls the listener once each time the user taps a **Submit form** button and the form is valid:

1. The SDK checks the fields. A form that is not valid shows its errors and does not call the listener.
2. The SDK saves the [user attributes](saving-to-user-attributes) of the fields.
3. The SDK calls the listener, on the main thread in Swift and Kotlin.
4. The button runs its next action, for example **Close**. It does not wait for the network calls of your listener.

The SDK does not call the listener when a field saves its attribute right away, when the user leaves a field, or when the user closes the Screen.

Do not close the Screen in the listener: use the action **After submission** of the button. On Android, an exception in the listener stops the next actions of the button.

# Quizzes

From SDK 6.4.0, each quiz is a form. When the user validates a quiz, your app receives a call with the form id `<quiz id>_form` and the answer of the quiz, with the id of the quiz as key. An app that does not set a form listener sees no change.

```json
{ "source": "other", "source_other": "A podcast" }
```

See [Add a free-text answer to a quiz](quiz-free-text-answer).

# Events

A field of a form sends no `OPTIONS_SELECTED` and no `OPTIONS_VALIDATED` event: its value goes only to your form listener, and to its user attribute when it saves one.

A quiz keeps its two events, also when it is in a form. See [UI SDK events](ui-sdk-events-list).