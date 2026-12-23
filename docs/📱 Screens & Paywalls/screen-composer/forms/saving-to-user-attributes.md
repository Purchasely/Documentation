---
title: Save answers to user attributes
excerpt: >-
  Keep the answers of a Screen as custom user attributes, use them in your
  Audiences and show them again at the next display.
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
      slug: quiz-free-text-answer
      title: Add a free-text answer to a quiz
---
<Callout icon="📘" theme="info">
  ### Availability

  Text fields, switches and radio buttons save user attributes from version **6.4.0** of the Purchasely SDK on **iOS**, **Android**, **React Native**, **Flutter** and **Cordova**.
</Callout>

A field of a Screen can save its answer as a [custom user attribute](custom-user-attributes). Then you can:

* target the user with an [Audience](audiences) built on this attribute;
* show or hide components with the [conditional visibility](conditional-visibility#user-attribute-value) **User attribute value**;
* read the attribute in your app, or receive it with the [custom user attribute listener](custom-user-attribute-listener).

Saving a user attribute is independent from the [form](building-a-form): a field can save an attribute, send its value in a form, or both.

# Choose the user attribute

1. Create the custom user attribute in the Console, if it does not exist yet (see [Custom user attributes](custom-user-attributes)).
2. Select the field in the Screen Composer.
3. In its **User attribute** section, turn on **Save as user attribute**, then choose the attribute.

The list shows only the attributes that the field can save:

| Field | Attribute types |
| :-- | :-- |
| [Text field](text-fields) | String |
| [Switch](switches) | Boolean or String |
| [Radio buttons](radio-buttons) | String |

For radio buttons, the attribute belongs to the group: you set it once, on any picker of the group.

<Image src="https://files.readme.io/f54cb2da35607516ac97ab6fb3796a2f18a8a6cc7c41046283acc94626708168-image.png" border={true} />

# Prefill with the saved value

A text field that saves a user attribute can show the saved value the next time. The user does not type the same answer twice: they check it, and change it if they want.

1. Select the text field and turn on **Save as user attribute**, then choose the attribute.
2. Keep **Prefill with the saved value** on. It is on by default.

When the Screen opens:

* if the attribute has a value for this user, the field shows it, and the user can change it;
* if the attribute has no value, the field is empty and shows its placeholder.

For example, a user types their first name during the onboarding. Later, a "Complete your profile" Screen with a text field on the same attribute opens with this first name.

Turn the setting off to show an empty field at each display, for example for a new comment each time.

This setting exists for text fields only.

# When the SDK saves the attribute

See [When to save](building-a-form#when-to-save). By default, a field in a form saves its attribute only when the user sends a valid form.

* The SDK saves a value only when it is valid. A text with a wrong format saves nothing.
* When the user empties a text field, the SDK deletes the attribute.
* When the value does not change, the SDK does not save it again.
* When the field is not in a form, each save sends one `OPTIONS_SELECTED` event. A field of a form sends no event.

# User consent

The attributes that a Screen saves (text field, switch, radio buttons, quiz) are optional data. When the user withdraws the `personalization` purpose with `revokeDataProcessingConsent`, the SDK does not save them. See [Privacy settings](privacy-settings).