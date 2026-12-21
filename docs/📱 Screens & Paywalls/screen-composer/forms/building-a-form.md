---
title: Build a form
excerpt: >-
  Group text fields, switches and radio buttons in a form, make them required,
  and add the button that sends the form to your app.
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
      slug: saving-to-user-attributes
      title: Save answers to user attributes
---
<Callout icon="📘" theme="info">
  ### Availability

  Forms are available from version **6.4.0** of the Purchasely SDK on **iOS** and **Android**. On an older SDK, the Screen does not show the text fields, and the submit button goes directly to its next action.
</Callout>

A form groups the fields of a Screen. When the user taps the submit button, the SDK checks the fields, saves their user attributes and sends all their values to your app in one call.

This page uses one example from start to end: an onboarding Screen that asks the first name, the email address and the consent to the newsletter, in a form `onboarding_profile`.

# 1. Create the form

1. Select a field of the Screen: a [text field](text-fields), a [switch](switches) or a picker used as a [radio button](radio-buttons).
2. In its **Form** section, open the **Form id** list.
3. Click **Create new Form id** and write a name that your developers will recognize, for example `onboarding_profile`.

Your app receives this id with the values, so it knows which form the user sent.

* Each Screen comes with a form `form_1`. You can use it, but you cannot rename it.
* To rename a form, select it in the **Form id** list and rename it. All the fields and buttons of the form follow the new name. If the Screen is already published, your app must also handle the new id.
* To take a field out of the form, choose **None**.

<!-- TODO NICO: upload 7-form-id-list.png (in ~/Purchasely/tmp/forms/) to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="The Form id list of a field, with the forms of the Screen, the forms of its quizzes and Create new Form id" />
-->

# 2. Add the fields

For each field of the form, select the field and choose the same **Form id** in its **Form** section.

The **Form** section of a field shows:

* **Form id**: the form of the field.
* **Field name** (or **Switch name**, or **Group name**): the key that your app reads. The name contains letters, numbers and underscores only, and it is unique in the Screen.
* **Required**: see the next step.

In the example, the form `onboarding_profile` has three fields: `first_name` (text field), `email` (text field with the input type **Email**) and `newsletter` (switch).

# 3. Make fields required

Turn on **Required** on each field that the user must fill. The submit button stays disabled until all the required fields are valid.

| Field | Required means |
| :-- | :-- |
| Text field | The field is not empty and its text has the correct format. When **Required** is off, the field can stay empty, but a wrong format still blocks the form. |
| Switch | The switch is on (`true`). Use it for a consent. |
| Radio buttons | The user selected one of the pickers, whichever it is. |

A text field that a [conditional visibility](conditional-visibility) hides is never required: it does not block the form, and it gives no value.

# 4. Add the submit button

1. Select the button that sends the form, for example **Continue**.
2. Set its **On tap** action to **Submit form**.
3. Choose the form in the list. The panel lists the fields of the form, and shows which ones are required.
4. Choose the action **After submission (optional)**: it runs only when the form is valid, after your app received the values. For example **Close**, or **Open Screen** for the next step of your onboarding. With **None**, the Screen stays open.

The button stays disabled until all the required fields are valid. Use the **Disabled** style of the button to show it.

<!-- TODO NICO: upload 8-submit-form-action.png (in ~/Purchasely/tmp/forms/) to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="A button with the action Submit form: form id, the fields of the form and the action after submission" />
-->

# 5. Check the warnings

The Console warns you when your app would receive nothing:

* **No button submits the form**: the **Form** section of a field shows this warning. Select a button and set its **On tap** action to **Submit form**.
* **The form has no fields**: the submit button shows this warning. Select a field and choose the form in its **Form** section.

The **Form** section also lists the names that your app receives for this form.

# When to save

A field can also save its value as a [user attribute](saving-to-user-attributes). The **When to save** setting tells when:

* **When the form is submitted** (default): the SDK saves the attribute only when the user sends a valid form.
* **As soon as the user leaves the field** (text field), **As soon as the user taps the switch** (switch) or **As soon as the user taps a picker** (radio buttons): the SDK saves the attribute right away, also when the user never sends the form.

When a field is not in a form:

* A text field saves its attribute as soon as the user leaves the field.
* A group of radio buttons saves its attribute as soon as the user taps a picker.
* A switch does not save its attribute until you choose **Save as soon as the user taps the switch** (see [Switches](switches#when-to-save)).

# Several forms in one Screen

A Screen can have several forms, each with its own submit button. Each button checks and sends only the fields of its form.

# Copy, paste and duplicate

* A copied field gets its own name and its own state. A change on the copy does not change the source.
* When you paste a form in a Screen that already uses its id as a field name, the form gets the next free id, for example `form_2`. The submit buttons of the copy follow it.
* **Duplicate screen** keeps the forms and their fields.

# Test the form

Use the [preview](preview) of the Screen Composer, or display the Screen in your app with an SDK 6.4.0 or later. Check that:

* the submit button stays disabled until the required fields are valid;
* a wrong format shows the error message of the field;
* your app receives the values with the form id (see [Receive form values in your app](receiving-form-values)).
