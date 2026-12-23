---
title: Add a free-text answer to a quiz
excerpt: >-
  Add an answer "Other" to a quiz, with a text field where the user types their
  own answer.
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
      slug: receiving-form-values
      title: Receive form values in your app
---
<Callout icon="📘" theme="info">
  ### Availability

  A free-text answer in a quiz is available from version **6.4.0** of the Purchasely SDK on **iOS**, **Android**, **React Native**, **Flutter** and **Cordova**. On an older SDK, the Screen does not show the text field, and the quiz works as before.
</Callout>

A quiz gives a list of answers. Sometimes the user wants to give another answer. With a free-text answer, the quiz shows a text field when the user selects the answer "Other", and your app receives the text.

This page uses one example from start to end: the quiz `source`, "How did you hear about us?", with the answers `web`, `friend` and `other`. When the user selects `other`, a text field `source_other` asks "Please specify".

<Image src="https://files.readme.io/b3edb488fbaa6034494c4114a52a5e07dea5f4b5591a8f39cf4b31e24bf7caf7-image.png" align="center" width="350px" border={true} />

# How it works

From SDK 6.4.0, each quiz is a form. Its form id is the id of the quiz followed by `_form`, for example `source_form`. The answer "Other" is a normal answer of the quiz. In the Screen Composer, you turn on **Free text answer** on this answer: the Console adds a [text field](text-fields) and puts it in the form of the quiz.

* The text field shows only while the user selects this answer.
* When it is hidden, it does not block the quiz and it sends nothing.

# 1. Add the answer "Other" to the quiz

1. Add an answer to the quiz, for example with the value `other`. See [Leveraging Quizzes to fetch User Insights](user-insights).
2. In your Screen, add a picker for this answer, with the text "Other". Its **On tap** action is **Select quiz answer**, with your quiz and the value `other`.

# 2. Turn on Free text answer

1. Select the picker of the answer "Other".
2. In its **On tap** section, turn on **Free text answer**. The switch shows when the quiz and the value are chosen.

<Image src="https://files.readme.io/2b13a1438b4ad5291d298aa2559d9e771e3b5c2d3260da433552b4f0788e8b01-image.png" border={true} />

The Console adds a **Text input** component just after the answer, already configured:

| Setting | Value |
| :-- | :-- |
| **Conditional visibility** | **Quiz answer selected**: the quiz `source` and the answer `other` |
| **Form id** | The form of the quiz. The list shows it with the question of the quiz, "How did you hear about us?". Your app receives the form id `source_form`. |
| **Field name** | The id of the quiz and the value of the answer, for example `source_other` |
| **Required** | On: the user must type a text after they select "Other" |
| **Placeholder** | "Please specify" |

<Image src="https://files.readme.io/fc63f37ae658819d16dc3677947bc4871a6f388377ad093a4c51995551cfb1c8-image.png" border={true} />


![](https://files.readme.io/d984ba1aea09bbc430d6df0f54887a573bb22ee379e36f6873d52b67aaa59152-image.png)

It is a normal text field. Select it to change its name, its placeholder, its [input type](text-fields#input-types) or its styles, or turn off **Required** if the text is optional.

When you turn off **Free text answer**, the Console deletes the text field. Use **Undo** to get it back.

<Callout icon="💡" theme="default">
  You can also add the text field yourself: drag a **Text input** component into the Screen, set its [conditional visibility](conditional-visibility#quiz-answer-selected) to the answer "Other", and choose the form of the quiz in its **Form** section. The **Free text answer** switch then shows as on.
</Callout>

# 3. Add a Continue button

The user needs time to type the text. So the quiz must not move on at the first tap:

1. On the picker of an answer, turn off **Validate on selection**. This setting applies to the whole quiz.
2. Add a button with the action **Submit Quiz Answer** on the quiz.

The button stays disabled until the user selects an answer and, for "Other", types a text when the field is required.

When the quiz validates on selection, the Console shows a warning on the quiz and on the text field.

If you put the quiz in one of your own [forms](building-a-form), the text field goes in this form too. In this case, use a button with the action **Submit form** on your form.

# What your app receives

Your app receives the answers in the [form listener](receiving-form-values), with the form id `source_form`:

* The user selected `web`:

  ```json
  { "source": "web" }
  ```

* The user selected `other` and typed "A podcast":

  ```json
  { "source": "other", "source_other": "A podcast" }
  ```

The text field can also save its text as a [user attribute](saving-to-user-attributes).

# Limitations

* The quiz results in the Console count the answer `other`. They do not show the texts that the users typed: only your app receives them.