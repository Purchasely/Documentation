---
title: Switches
excerpt: >-
  Add an on/off switch to a Screen: a consent, a preference or an option, sent
  to your app and saved as a user attribute.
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
      slug: radio-buttons
      title: Radio buttons
---
<Callout icon="📘" theme="info">
  ### Availability

  Switches in forms, and the settings of this page, are available from version **6.4.0** of the Purchasely SDK on **iOS** and **Android**.
</Callout>

A switch lets the user turn an option on or off, for example "Send me the weekly newsletter" or "I accept the terms of use". You can send its state to your app with a [form](building-a-form), save it as a [user attribute](saving-to-user-attributes), and show or hide other components with it.

# Add a switch

1. In the Screen Composer, drag the **Switch** component into your Screen.
2. Give it a **Switch name**, for example `newsletter`. Your app reads the state with this name. The name contains letters, numbers and underscores only, and it is unique in the Screen. A new switch gets `switch_1`, `switch_2` and so on.
3. Choose its **Default switch state**: the state when the Screen opens.
4. Choose a form in the **Form** section, a user attribute in the **User attribute** section, or both.

Each switch has its own state. Two switches never share a state, also when you copy and paste a switch.

<!-- TODO NICO: upload 3-switch-settings.png (in ~/Purchasely/tmp/forms/) to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="Settings, Form and User attribute sections of a switch: default state, form id, switch name, attribute, states and values, when to save" />
-->

# States and values

A switch has two states: `true` (on) and `false` (off). These states never change.

The **value** of a state is what the SDK saves and sends:

* With a **Boolean** user attribute, or with no user attribute, the values are `true` and `false`. Your app receives a Boolean.
* With a **String** user attribute, you can choose the value of each state in **States and values**, for example `subscribed` and `unsubscribed`. The SDK saves this text in the attribute, and your app receives the same text.

The default state, **Required** and the [conditional visibility](conditional-visibility) always use the states `true` and `false`, not the values.

# Required

In a form, **Required** means that the switch must be on (`true`) before the user can send the form. The submit button stays disabled until then. Use it for a consent, for example "I accept the terms of use".

When **Required** is off, the two states are valid answers.

# When to save

The **When to save** setting tells when the SDK saves the user attribute of the switch:

* **When the form is submitted** (default, in a form): the SDK saves the attribute only when the user sends a valid form.
* **As soon as the user taps the switch**: the SDK saves the attribute at each tap, also if the user never sends the form.

When the switch is not in a form, its answer is not saved until you choose **Save as soon as the user taps the switch**. With this choice, the SDK also saves the default state when the Screen opens.

# Show or hide components with a switch

In the [conditional visibility](conditional-visibility#switch-state) of a component, choose **Switch state**, then the switch and its state. For example, show a text "You will receive one email per week" only when the switch `newsletter` is `true`.

# Design the switch

| Section | Settings |
| :-- | :-- |
| **Layout** | **Toggle alignment** and **Space toggle and text**, when the switch has a text. |
| **Size** | The width of the whole switch: **Fill**, **Fixed** or **Relative**. |
| **Toggle** | The track of the switch: its background in the **Activated** tab (switch on) and in the **Deactivated** tab (switch off), its border, width, height and **Inner padding**. |
| **Thumb** | The round part that moves: its color, border, width and height. |

<!-- TODO NICO: upload 4-switch-styles.png (in ~/Purchasely/tmp/forms/) to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="Layout, Size, Toggle and Thumb sections of a switch" />
-->
