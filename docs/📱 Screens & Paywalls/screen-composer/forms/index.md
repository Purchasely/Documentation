---
title: Forms
excerpt: >-
  Collect answers in a Screen with text fields, switches and radio buttons, then
  send them to your app in one call when the user taps a button.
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
      slug: text-fields
      title: Text fields
    - type: basic
      slug: building-a-form
      title: Build a form
---
<Callout icon="📘" theme="info">
  ### Availability

  Text fields and forms are available from version **6.4.0** of the Purchasely SDK on **iOS**, **Android**, **React Native**, **Flutter** and **Cordova**. On an older SDK, the Screen does not show the text fields, and the submit button goes directly to its next action.
</Callout>

A form collects answers in a Screen. The user fills the fields, then taps a button. The SDK checks the fields, saves the answers and sends all of them to your app in one call.

# Feature overview

See in 90 seconds how to build a form in the Screen Composer, and how your app receives the answers.

<HTMLBlock>{`
<div style="margin: 24px 0; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 12px rgba(0,0,0,0.08);">
  <div style="position: relative; padding-bottom: 56.25%; height: 0;">
    <iframe
      src="https://www.loom.com/embed/b91917f8023244318d07dddc5e06e269?hide_owner=true&hide_share=true&hide_title=true&hideEmbedTopBar=true"
      title="Forms in the Screen Composer: feature overview"
      loading="lazy"
      frameborder="0"
      allowfullscreen
      style="position: absolute; top: 0; left: 0; width: 100%; height: 100%;">
    </iframe>
  </div>
</div>
`}</HTMLBlock>

With forms, you can:

* **Build an onboarding profile**: first name, age range, goals, notification preferences.
* **Collect an email address** before a trial or a newsletter.
* **Ask for a consent**: a switch that the user must turn on before they continue.
* **Ask a question with a free answer**: a quiz answer "Other" with a text field, see [Add a free-text answer to a quiz](quiz-free-text-answer).

<Image src="https://files.readme.io/7a1ca40b992eb7e1c0c69f3d22c8fb5fa23d0f4ac0c48900c02483041a3ec606-image.png" border={true} />

<br />

You build the form in the Screen Composer. Your app does not need a release to change a field, its order or its style.

Your app gets the values directly from the SDK. If a field does not save a user attribute, the SDK does not keep a copy of its value and does not send it to Purchasely. You can collect personal data, such as an email address, and keep it only in your app.

# How a form works

```mermaid
flowchart LR
  A["Fields<br/>text field, switch,<br/>radio buttons, quiz"] --> B["Form<br/>form id"]
  B --> C["Button<br/>action Submit form"]
  C --> D["Your app<br/>form listener"]
  C --> E["User attributes<br/>optional"]
```

1. **The fields.** A form contains [text fields](text-fields), [switches](switches) and [radio buttons](radio-buttons). From SDK 6.4.0, each quiz is also a form (see [Quiz](quiz)).
2. **The form.** Each field has a **Form id**. The fields with the same form id are checked and sent together. Each field also has a name: your app reads the value of the field with this name. You can edit the Form Id directly in the composer.
3. **The button.** A button with the action **Submit form** sends the form. It stays disabled until all the required fields are valid.
4. **What happens when the user taps the button**:
   * The SDK checks each field. A required field that is empty, or a text that has a wrong format, blocks the form and shows its error message.
   * The SDK saves the [user attributes](saving-to-user-attributes) of the fields if you've configured it that way
   * The SDK sends all the values to [your app](receiving-form-values), with the form id.
   * The button runs its next action, for example **Close** or **Open Screen**.

A text field that a [conditional visibility](conditional-visibility) hides does not count in its form: it does not block the form, and your app receives no value for it.

# The pages of this section

| Page | What you learn |
| :-- | :-- |
| [Text fields](text-fields) | Add a text field, choose its input type, its error message and its styles. |
| [Switches](switches) | Add a switch, its two states, its values and its styles. |
| [Radio buttons](radio-buttons) | Make a question with one answer from pickers with the action **Select option**. |
| [Build a form](building-a-form) | Create a form, name its fields, make them required and add the button that sends it. |
| [Save answers to user attributes](saving-to-user-attributes) | Keep an answer as a user attribute, and prefill a text field with it at the next display. |
| [Add a free-text answer to a quiz](quiz-free-text-answer) | Turn on **Free text answer** on an answer "Other", so that the user types their own answer. |
| [Receive form values in your app](receiving-form-values) | Set the form listener of the SDK and read the values. |

# Limitations

* On **tvOS**, a text field is read only. It never blocks the form.
* A form sends its values only when the user taps the button. When the user closes the Screen before, your app receives nothing. A field that saves its user attribute right away keeps its value (see [When to save](building-a-form#when-to-save)).