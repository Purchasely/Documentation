---
title: Text fields
excerpt: >-
  Let the user type a text in a Screen: an email address, a first name, a number
  or a free answer.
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
      slug: building-a-form
      title: Build a form
---
<Callout icon="📘" theme="info">
  ### Availability

  Text fields are available from version **6.4.0** of the Purchasely SDK on **iOS** and **Android**. On an older SDK, the Screen does not show the text field. On **tvOS**, a text field is read only.
</Callout>

A text field lets the user type a text in a Screen. You can send the text to your app with a [form](building-a-form), save it as a [user attribute](saving-to-user-attributes), or both.

# Add a text field

1. In the Screen Composer, open the library of components.
2. Drag the **Text input** component into your Screen.
3. In the settings of the component, give the field a **Field name**, for example `first_name`. Your app reads the value with this name. The name contains letters, numbers and underscores only, and it is unique in the Screen.
4. Choose a form in the **Form** section, or a user attribute in the **User attribute** section (see [Build a form](building-a-form)).

TODO NICO: replace the image below with 05-text-field-form.png (the current one shows a setting that no longer exists)

<Image src="https://files.readme.io/39014c840dd78276012b96603638a819d15ef066cca766d099af9cf5fdaf8161-1-text-field-settings.png" border={true} />

# Settings

| Setting | What it does |
| :-- | :-- |
| **Input type** | Sets the keyboard, the autofill and the format check. See the table below. |
| **Multiline** | Lets the user type several lines. The Return key types a new line. **Max lines** sets the height of the field, in lines (3 by default). A longer text scrolls in the field. |
| **Max length** | The user cannot type more characters than this. Leave it empty for no limit. |
| **Placeholder** (section **Text**) | The text that shows in the empty field, for example `Your email`. Its color is **Placeholder color**. |
| **Error message** (section **Text**) | The text that shows under the field when its value is not valid, for example `Enter a valid email address`. **Error message spacing** sets the space between the field and the message. |
| **Alignment** (section **Layout**) | The alignment of the field. |
| **Required** | The submit button of the form stays disabled until the field is filled in correctly. This setting is in the **Form** section. |
| **Prefill with the saved value** (section **User attribute**) | When the Screen opens, the field shows the value already saved for this user. See [Prefill with the saved value](saving-to-user-attributes#prefill-with-the-saved-value). |

## Input types

| Input type | Keyboard | Format check |
| :-- | :-- | :-- |
| **Text** | Standard keyboard | None |
| **Email** | Email keyboard | An email address, for example `name@example.com` |
| **Number** | Number pad | Digits, with one decimal separator (a point or a comma) |
| **Phone** | Phone pad | Digits, spaces, parentheses, points and dashes, with an optional `+` at the start |
| **Name** | Standard keyboard, with the autofill of names | None |
| **Postal address** | Standard keyboard, with the autofill of addresses | None |

An empty field never has a format error. When the field is not required, the user can leave it empty, but a text with a wrong format still blocks the form.

When the field saves a user attribute, the value must also fit the type of the attribute. For example, `1.5` is not a valid value for an attribute of type `int`.

# Styles

A text field has three states:

* **Default**: the field when the user does not type in it.
* **Focused**: the field when the user types in it.
* **Error**: the field when its value is not valid.

In the **Text** section, the **Typography** has a **Default** tab and an **Error** tab. The **Error** tab sets the style of the error message. The **Background** and **Border** sections have a tab for each of the three states.

A state uses the styles of the **Default** state for each setting that it does not change.

<Image src="https://files.readme.io/3f9d335e8b993636b3532e6b1aa8d28678a07cbd39cbf49ac95be412cdf8b8f9-image.png" border={true} />

# The keyboard

* The keyboard has a bar with **Next**, which goes to the next visible field of the Screen, and **Done** on the last field.
* The SDK moves the Screen up so that the keyboard does not cover the field.
* A tap on a button closes the keyboard before the button runs its action.

# What the user sees and what is sent

* While the user types, the SDK sends no event.
* When the form is sent, the SDK removes the spaces at the start and at the end of the text.
* A field that the user leaves empty gives no value to your app.
* When the user empties a field that saves a user attribute, the SDK deletes the attribute.