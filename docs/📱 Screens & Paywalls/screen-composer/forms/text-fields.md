---
title: Text fields
excerpt: >-
  Let the user type a text in a Screen: an email address, a first name, a
  number or a free answer.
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

<!-- TODO(screenshot): upload the settings panel of a Text input component, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="Settings panel of a text field: field name, input type, form and user attribute" />
-->

# Settings

| Setting | What it does |
| :-- | :-- |
| **Input type** | Sets the keyboard, the autofill and the format check. See the table below. |
| **Multiline** | Lets the user type several lines. The Return key types a new line. **Max lines** sets the height of the field, in lines (3 by default). A longer text scrolls in the field. |
| **Max length** | The user cannot type more characters than this. Leave it empty for no limit. |
| **Placeholder** | The text that shows in the empty field, for example `Your email`. Its color is **Placeholder color**. |
| **Error message** | The text that shows under the field when its value is not valid, for example `Enter a valid email address`. **Error message spacing** sets the space between the field and the message. |
| **Alignment** | The alignment of the text in the field: left, center or right. |
| **Auto focus** | When a tap shows this field, the field is selected and the keyboard opens. See [Auto focus](#auto-focus). |
| **Required** | The submit button of the form stays disabled until the field is filled in correctly. This setting is in the **Form** section. |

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

A text field has three states. Each state has its own **Typography**, **Background** and **Border**:

* **Default**: the field when the user does not type in it.
* **Focused**: the field when the user types in it (**Background focused**, **Border focused**).
* **Error**: the field when its value is not valid. The error message uses the error typography.

A state uses the styles of the **Default** state for each setting that it does not change.

<!-- TODO(screenshot): upload a text field in its three states (default, focused, error), then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="A text field in its default, focused and error states" />
-->

# The keyboard

* The keyboard has a bar with **Next**, which goes to the next visible field of the Screen, and **Done** on the last field.
* The SDK moves the Screen up so that the keyboard does not cover the field.
* A tap on a button closes the keyboard before the button runs its action.

# Auto focus

When **Auto focus** is on, a tap that shows the field selects it and opens the keyboard. Use it for a field that a [conditional visibility](conditional-visibility) shows, for example the text of a quiz answer "Other" (see [Add a free-text answer to a quiz](quiz-free-text-answer)).

* Auto focus does nothing when the Screen opens.
* When a tap shows two fields with Auto focus, the SDK selects the first one in the order of **Next**.
* When you choose the form of a quiz for a text field, the Console turns Auto focus on. You can turn it off.

# What the user sees and what is sent

* While the user types, the SDK sends no event.
* When the form is sent, the SDK removes the spaces at the start and at the end of the text.
* A field that the user leaves empty gives no value to your app.
* When the user empties a field that saves a user attribute, the SDK deletes the attribute.
