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

  A free-text answer in a quiz is available from version **6.4.0** of the Purchasely SDK on **iOS** and **Android**. On an older SDK, the Screen does not show the text field, and the quiz works as before.
</Callout>

A quiz gives a list of answers. Sometimes the user wants to give another answer. With a free-text answer, the quiz shows a text field when the user selects the answer "Other", and your app receives the text.

This page uses one example from start to end: the quiz `source`, "How did you hear about us?", with the answers `web`, `friend` and `other`. When the user selects `other`, a text field `source_other` asks "Tell us more".

<!-- TODO NICO: screenshot not taken yet. Take 10-quiz-other-text-field.png on a device or a simulator (a real quiz Screen, answer Other selected, its text field open with the keyboard), upload it to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="A quiz How did you hear about us, with the answer Other selected and its text field" />
-->

# How it works

From SDK 6.4.0, each quiz is a form. Its form id is the id of the quiz followed by `_form`, for example `source_form`. The answer "Other" is a normal answer of the quiz. The text field is a normal [text field](text-fields) in the form of the quiz:

* it shows only when the user selects the answer "Other";
* when it is hidden, it does not block the quiz and it sends nothing.

You need no special answer type and no code.

# 1. Add the answer "Other" to the quiz

Add an answer to the quiz, for example with the value `other` and the text "Other". See [Leveraging Quizzes to fetch User Insights](user-insights).

![](https://files.readme.io/80d31e098a2e4d9736f657e3f9764a833d35fda404195de2a5296c7c58c37f90-image.png)

# 2. Add the text field

1. On the picker associated with the value "other", click on the "Add text field" button or drag a **Text input** component into the Screen, for example under the quiz.
   <Image src="https://files.readme.io/d4310e1499c1f76fbdf45a2ffd14bfd795bc85aefe917c52e9bafa32c025136b-image.png" border={true} />

2. Give it a **Field name**, for example `source_other`.
3. Write a **Placeholder**, for example "Tell us more".

# 3. Show the field only for the answer "Other"

In the [conditional visibility](conditional-visibility#quiz-answer-selected) of the text field, choose **Quiz answer selected**, the quiz `source` and the answer `other`.

The field is hidden while the user has not selected "Other". When the user selects another answer, the field hides again.

# 4. Put the field in the form of the quiz

In the **Form** section of the text field, choose the form of the quiz. The list shows it after your own forms, with the name of the quiz.

When you choose the form of a quiz, the Console turns on **Auto focus**: when the user selects "Other", the field is selected and the keyboard opens.

Turn on **Required** if the user must type a text after they select "Other". A hidden field is never required, so the other answers still work.

# 5. Add a Continue button

The user needs time to type the text. So the quiz must not move on at the first tap:

1. On the quiz, turn off **Validate on selection**.
2. Add a button with the action **Submit Quiz Answer** on the quiz.

When the quiz validates on selection, the Console shows a warning on the quiz and on the text field.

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

* The quiz results in the Console count the answer `other`. They do not show the texts that the users typed.