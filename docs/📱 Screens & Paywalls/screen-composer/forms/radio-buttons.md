---
title: Radio buttons
excerpt: >-
  Ask a question with one answer, for example a gender or an age range, with
  pickers that have the action Select option.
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

  Radio buttons in forms are available from version **6.4.0** of the Purchasely SDK on **iOS** and **Android**.
</Callout>

Radio buttons ask a question with one answer, for example "What is your age range?". The user selects one answer. When the user selects another answer, the first one is deselected.

In the Screen Composer, radio buttons are **pickers with the action Select option**. The pickers that share the same **Group name** make one question. There is no container component: you can put the pickers anywhere in the Screen, in a vertical stack, in a horizontal stack or in a grid.

This page uses one example from start to end: a question "What is your age range?" with three answers, sent to the app with the name `age_range`.

<!-- TODO NICO: upload 5-radio-buttons-screen.png (in ~/Purchasely/tmp/forms/) to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="A Screen with a text field, two switches and three pickers used as radio buttons: 18-24, 25-34 and 35 and above" />
-->

# 1. Add one picker for each answer

1. Drag a **Picker** component into your Screen.
2. Put the text of the answer in the picker, for example `18-24`.
3. Do the same for the other answers: `25-34` and `35 and above`.

# 2. Set the action Select option

On each picker, set the **On tap** action to **Select option**.

* The first picker with this action creates the group `group_1`.
* The next pickers join the first group of the Screen.

The settings of the action show the group of the picker, its value and the sections **Form** and **User attribute**.

# 3. Name the group

In **Group name**, write the name that your app reads, for example `age_range`.

* Pickers with the same group name share one answer.
* The name contains letters, numbers and underscores only, and it is unique in the Screen.
* When you rename the group, the pickers and the [conditional visibility](conditional-visibility) rules that use it keep working.

When a group has only one picker, the Console shows a warning: select the other pickers and choose the same group name.

# 4. Give each picker a value

In **Value**, write the value that your app receives when the user selects this picker, for example `18_24`, `25_34` and `35_plus`.

* Each value is unique in the group.
* The Console refuses an empty value, or a value that another picker of the group already has.
* The values `true` and `false` arrive in your app as Booleans. All the other values arrive as texts.

<!-- TODO NICO: upload 6-select-option-settings.png (in ~/Purchasely/tmp/forms/) to ReadMe, then replace this comment with:
<Image align="center" className="border" border={true} src="REPLACE_WITH_FILES_README_IO_URL" alt="On tap and Form sections of a picker with the action Select option: group name age_range, value, the pickers of the group, form id and Required" />
-->

# 5. Choose a default answer (optional)

Turn on **Selected by default** on one picker. This picker is selected when the Screen opens. Only one picker of the group can be selected by default.

When a picker is selected by default, the question always has an answer: **Required** is always met.

# 6. Design the selected answer

Each picker has a **Selected** state. Use it to show which answer the user selected, for example a colored border, a different background or a filled radio icon.

Style the **Default** state first. The **Selected** state changes only the settings that you set in it.


# 7. Set the form, Required and the user attribute

The **Form** and **User attribute** sections of a picker apply to the whole group. A change on one picker applies to all the pickers of the group, and the panel says so.

* **Form**: choose the form that sends the answer to your app (see [Build a form](building-a-form)).
* **Required**: the user must select one of the pickers, whichever it is. The submit button stays disabled until then.
* **User attribute**: choose a **String** attribute to save the answer, for example `age_range`. See [Save answers to user attributes](saving-to-user-attributes).

When the group is not in a form, the SDK saves the user attribute as soon as the user taps a picker.

# 8. Add a second question (optional)

For a second question, add other pickers and give them another group name, for example `goal`. Each group is one question with one answer.

When you move a picker to another group, it keeps its value. When the value is already in the new group, the picker gets the next free value, for example `18_24_2`.

# 9. Copy and paste

* When you copy one picker and paste it, you get one more answer in the same group. Its value gets a suffix, for example `18_24_2`.
* When you copy all the pickers of a group (at least two) and paste them, you get a new question with a new group name, for example `age_range_2`, in the same form.
* When you paste the pickers in another Screen, the Console creates the group in this Screen.

# 10. Show or hide components with the answer

In the [conditional visibility](conditional-visibility) of a component, choose the group and one of its values. For example, show a text "Our plans for students" only when `age_range` is `18_24`.

# 11. What your app receives

When the user sends the form, your app receives the value of the selected picker with the group name as its key:

```json
{
  "age_range": "25_34"
}
```

When the user selected no picker, and the question is not required, the group gives no value. See [Receive form values in your app](receiving-form-values).
