---
title: MCP tool reference
excerpt: >-
  Every tool of the Purchasely MCP server, grouped by domain, with its access type
deprecated: false
hidden: false
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
{/* Generated from the client MCP catalog of Purchasely-Backend (commit 80521dca96): the tool classes of app/lib/management/mcp/tools and the summary, description and annotations of their Operations. Third-party view: tools with surfaces :client, without first_party_only. Do not edit the tables by hand: generate them again when the catalog changes. */}

This page lists the 163 tools that the Purchasely MCP server offers to AI assistants: 94 read tools and 69 write tools. The names are the names your assistant sees.

* **Read**: the tool reads data. It changes nothing.
* **Write**: the tool creates something new. It does not change existing data.
* **Write, changes existing data**: the tool changes, publishes, starts, stops or deletes something that exists. Most AI assistants ask you to confirm before they call such a tool.

Your assistant sees only the tools that your [permissions](/docs/mcp-authentication) allow. A connection with read-only permissions sees only the read tools.

The **Note** column marks the tools that are not open to every account:

* **A**: AI screen and flow creation and screen editing. Your Purchasely account must have this feature enabled.
* **B**: user attributes sent by your server. Your Purchasely account must have this feature enabled.
* **C**: campaign creation and editing. Your Purchasely account must have version 2 campaigns enabled.

To enable a feature, contact your Purchasely Customer Success Manager or the Purchasely support team.

## Apps and settings

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_category_tag` | Create a category tag | Write | Create a category tag on an application. |  |
| `create_font` | Create a custom font | Write | Create a custom font on an application. |  |
| `create_translation` | Replace all translations from a CSV file | Write, changes existing data | Replace ALL translations for an application from a CSV upload (key,&lt;lang1&gt;,&lt;lang2&gt;,... header). |  |
| `delete_category_tag` | Delete a category tag | Write, changes existing data | Permanently delete a category tag from an application. |  |
| `download_translations` | Download translations | Read | Download translation content (structured key/value map + raw CSV) for an application, or across every application you can reach. |  |
| `get_app` | Get an application | Read | Show an application. |  |
| `get_app_ai_metadata` | Get the app's AI metadata | Read | The app's AI metadata (brand description, imagery and tone instructions, colors palette, design system) that the screen generators read. |  |
| `get_app_brand_profile` | Get the app's brand profile | Read | The app's brand profile (design register, brand content), or null when the app has none. |  |
| `get_app_color_palette` | Get an application's colors palette | Read | Show an application's colors palette. |  |
| `get_category_tag` | Get a category tag | Read | Show a single category tag for an application. |  |
| `get_font` | Get a custom font | Read | Show a single custom font for an application. |  |
| `get_image_upload_link` | Get a link to upload a picture | Write | Answers a link to upload a picture the user has as a file on their computer (PNG, JPEG, WebP or GIF, 10 MB at most). | A |
| `get_platform` | Get a store platform | Read | Show one store platform configured for an application. |  |
| `list_apps` | List applications | Read | List your applications. |  |
| `list_category_tags` | List category tags | Read | List category tags for an application. |  |
| `list_client_errors` | List client errors | Read | List active, actionable client integration errors for an application (or across every application you can access). |  |
| `list_fonts` | List custom fonts | Read | List custom fonts for an application. |  |
| `list_platforms` | List store platforms | Read | List the store platforms (app_store/play_store/amazon/huawei) configured for an application. |  |
| `list_translations` | Get translation status | Read | List translation state (languages, key count, timestamps) for an application, or across every application you can reach. |  |
| `update_app` | Update an application | Write, changes existing data | Update an application's settings. |  |
| `update_app_color_palette` | Replace an application's colors palette | Write, changes existing data | Replace an application's colors palette. |  |
| `update_client_errors` | Update client errors in bulk | Write, changes existing data | Bulk-update client errors (mark read/unread, or resolved). |  |
| `update_font` | Update a custom font | Write, changes existing data | Update a custom font on an application. |  |
| `upload_screen_image` | Upload a picture for screens | Write | Host a PNG, JPEG, WebP or GIF picture (base64, 10 MB at most) for the app's screens and return its URL. | A |

## Products, plans and store catalogs

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_distribution` | Create a store distribution | Write | Add a store distribution (the store SKU / store_product_id) to a plan. |  |
| `create_plan` | Create a plan | Write | Create a plan for a product. product_type/period_type/level define the plan and cannot be changed once it has purchases. |  |
| `create_product` | Create a product | Write | Create a product for an application. |  |
| `delete_distribution` | Delete a store distribution | Write, changes existing data | Remove a store's distribution from a plan. |  |
| `get_distribution` | Get a store distribution | Read | Show a plan's distribution for one store (app_store/play_store/amazon/huawei/stripe). |  |
| `get_plan` | Get a plan | Read | Show a plan. |  |
| `get_product` | Get a product | Read | Show a product. |  |
| `get_product_catalog` | Get the products with their plans | Read | Every product of the app with its plans and their promo offers, in one answer. |  |
| `list_apple_in_app_purchases` | List Apple in-app purchases | Read | List Apple consumables, non-consumables and non-renewing subscriptions for the configured iOS app. |  |
| `list_apple_subscription_groups` | List Apple subscription groups | Read | List Apple subscription groups for the configured iOS app. |  |
| `list_apple_subscriptions` | List Apple subscriptions | Read | List Apple auto-renewing subscriptions of the configured iOS app: every subscription group in one call, or one group when subscription_group_id is given. |  |
| `list_distributions` | List store distributions | Read | List every store distribution (SKU) configured for a plan. |  |
| `list_google_offers` | List Google Play offers | Read | List Google Play offers for one subscription base plan, including phases, eligibility and regional configuration. product_id and base_plan_id come from the app's Google Play subscription catalog. |  |
| `list_google_one_time_products` | List Google Play one-time products | Read | List Google Play one-time products with localized listings and purchase options. |  |
| `list_google_subscriptions` | List Google Play subscriptions | Read | List Google Play subscriptions with base plans, billing periods, state, a regional price summary (full prices per region with the regions argument) and renewal/prepaid/installment details. |  |
| `list_plan_prices` | List plan prices in a currency | Read | The prices of the app's plans in one currency, per country and platform: price, intro price and periods. |  |
| `list_plans` | List plans | Read | List every plan configured for a product. |  |
| `list_products` | List products | Read | List products for an application. |  |
| `update_distribution` | Update a store distribution | Write, changes existing data | Update a store's distribution on a plan (its store_product_id and, for play_store, the Google Play base plan / SwG settings). |  |
| `update_plan` | Update a plan | Write, changes existing data | Update a plan's attributes and/or promo offers. |  |
| `update_product` | Update a product | Write, changes existing data | Update a product's name, description, icon, and/or default screen. |  |

## Screens

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_screen` | Create a screen | Write | Create a screen from a store payload. store.meta.id is "composer". | A |
| `delete_screen` | Delete a screen | Write, changes existing data | Delete a screen. |  |
| `duplicate_screen` | Duplicate a screen | Write | Duplicate a screen (content and draft) under a new name and vendor_id. | A |
| `edit_screen_with_ai` | Edit a screen with AI | Write, changes existing data | Start an AI edit of a screen from an instruction, in the user's words. | A |
| `generate_screen` | Generate a screen with AI | Write | Start an AI generation of a new screen from a brief. | A |
| `generate_screen_from_screenshots` | Copy a screen from screenshots with AI | Write | Start an AI copy of a screen from one or more screenshots (several for a screen taller than one, in order). | A |
| `get_component_store` | Get a component store entry | Read | Show a component store library entry (composer building block), metadata + content for privileged callers. |  |
| `get_screen` | Get a screen | Read | Show a screen (paywall). content/draft_content are returned only with the experiences.screens:edit scope. |  |
| `get_screen_generation` | Get a screen generation or edit | Read | The state of an AI screen run (a generation, a copy or an edit): pending or running (2 to 4 minutes for a generation, about 10 seconds for an edit), completed with the screen's id, console link and, for an edit, a summary of what... |  |
| `get_screen_screenshot` | Get a picture of a screen | Read | Answers a picture of a screen, for example after a generation or an edit, as an alternative to its store. mode full (default) shows the whole content, the scroll unrolled, as one picture per phone-high page, top to bottom. mode viewport... | A |
| `get_screen_template` | Get a screen template | Read | Show a screen composer template (global — not scoped to an application). |  |
| `get_screen_version` | Get a screen version | Read | Show a screen version (version metadata; the raw store content is returned only with the experiences.screens:edit scope). |  |
| `list_component_stores` | List component store entries | Read | List component store library entries (composer building blocks) for an application. |  |
| `list_gallery_screens` | List gallery screens | Read | List presentations for the screen gallery browsing UX (search/category_tag/template_identifier filters), metadata only. |  |
| `list_screen_templates` | List screen templates | Read | List screen templates from the composer library or the gallery. |  |
| `list_screen_versions` | List screen versions | Read | List a screen's versions (version metadata; the raw store content blob is not included). |  |
| `list_screens` | List screens | Read | List screens (paywalls) for an application, metadata only — no content/draft_content. |  |
| `publish_screen` | Publish a screen draft | Write, changes existing data | Publish the draft of a screen as its content. | A |
| `restore_screen_version` | Restore a screen version | Write, changes existing data | Write the content of an earlier screen version as the draft of the screen. | A |
| `set_default_screen` | Set the default screen | Write, changes existing data | Set a screen as the application's default screen. |  |
| `update_screen_draft` | Update a screen draft | Write, changes existing data | Replace the draft of a screen with a store payload. | A |
| `validate_screen` | Validate a screen draft | Read | Render the draft of a screen the way a publish would and return &#123; valid, errors &#125;. | A |

## Flows

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `add_flow_branch` | Add conditional branches to a flow with AI | Write, changes existing data | Add conditional branches to an existing flow, from one step: for each branch, users in its audience_id leave step from_step for a new step (generated, or an existing screen), which then leads to step rejoin_step; everyone else keeps the... | A |
| `add_flow_step` | Add a step to a flow with AI | Write, changes existing data | Insert one step into an existing flow (in-app or web2app), between two steps of its path: generates the screen (or reuses one with existing_screen_id), binds a quiz step to a survey and a user attribute, rewires the earlier step to it... | A |
| `check_flow_generation` | Check a flow generation or change before starting it | Read | Dry run of one of the four AI flow tools, named in `tool`, with its arguments as the other parameters: nothing starts. | A |
| `create_flow` | Create an in-app flow | Write | Create an in-app flow: a graph of steps, each displaying a screen, that the SDK opens through the deeplink ply/flows/&lt;vendor_id&gt;. content equal to draft_content publishes it right away. |  |
| `delete_flow` | Delete an in-app flow | Write, changes existing data | Delete an in-app flow. |  |
| `edit_flow_screens_with_ai` | Edit the screens of a flow with AI | Write, changes existing data | Edit several screens of an existing flow at once with one instruction: each screen gets an AI screen edit that knows its place in the flow (step k of n), then is saved AND published, because a flow shows its screens as published.... | A |
| `generate_flow` | Generate a flow with AI | Write | Start an AI generation of a multi-step flow from a plan: generates the new screens together, with one shared look and Continue buttons that open the next step, binds each quiz step to a survey that saves the answer in its own user... | A |
| `get_flow` | Get an in-app flow | Read | Show an in-app flow with its published and draft content. |  |
| `get_flow_generation` | Get a flow generation | Read | The state of an AI flow run: pending or running, with the state of each screen (2 to 5 minutes), completed with the flow's id and console link, or failed with the reason and the screens already saved, which a new run can reuse with... |  |
| `list_flows` | List in-app flows | Read | List the in-app flows of an application, newest first. |  |
| `update_flow` | Update an in-app flow | Write, changes existing data | Update an in-app flow (partial: omitted fields are left untouched). |  |

## Web2App funnels

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `activate_web_flow` | Activate a web flow | Write, changes existing data | Activate a web2app flow: creates or enables its web slug and returns the public and sandbox URLs. |  |
| `create_web_flow` | Create a web flow | Write | Create a web2app flow: a graph of steps, each displaying a screen, served as a funnel in the browser once activated. content equal to draft_content publishes it right away. |  |
| `delete_web_flow` | Delete a web flow | Write, changes existing data | Delete a web2app flow. |  |
| `get_web_activation` | Get web activation status | Read | Get the web activation status and URLs for a flow or screen. |  |
| `get_web_flow` | Get a web flow | Read | Show a web2app flow with its published and draft content. |  |
| `list_web_flows` | List web flows | Read | List the web2app flows (funnels opened in the browser) of an application, newest first. |  |
| `update_web_flow` | Update a web flow | Write, changes existing data | Update a web2app flow (partial: omitted fields are left untouched). |  |

## Placements, audiences, campaigns and A/B tests

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_audience` | Create an audience | Write | Create a targeting audience on an application. |  |
| `create_campaign` | Create a version 2 campaign | Write | Create a version 2 campaign (Campaigns v2) on an application. - A version 2 campaign targets placements (`placement_ids`) or trigger events (`config.when`), not both. - Only an event campaign takes caps. | C |
| `create_placement` | Create a placement | Write | Create a placement on an application. |  |
| `delete_audience` | Delete an audience | Write, changes existing data | Delete an audience. |  |
| `delete_placement` | Delete a placement | Write, changes existing data | Delete a placement. |  |
| `duplicate_placement` | Duplicate a placement's targeting | Write | Duplicate a placement's audience-targeting configuration — either into a NEW placement (name + vendor_id) or by copying it onto an EXISTING placement (target_id). |  |
| `get_ab_test` | Get an AB test | Read | Show an AB test. |  |
| `get_ab_test_variant_stats` | Get detailed stats for an AB test variant | Read | Per-dimension conversion + revenue stats for the variants of one AB test. |  |
| `get_campaign` | Get a campaign | Read | Show a campaign. |  |
| `get_placement` | Get a placement | Read | Show a placement. |  |
| `list_ab_tests` | List AB tests | Read | List AB tests for an application (excludes campaign-owned draft AB tests). |  |
| `list_audiences` | List audiences | Read | List audiences for an application. |  |
| `list_campaigns` | List campaigns | Read | List campaigns. |  |
| `list_placements` | List placements | Read | List placements for an application. |  |
| `remove_placement_audience` | Remove an audience from a placement | Write, changes existing data | Remove a single audience-targeting rule from a placement, by the audience's public_id. |  |
| `reorder_campaigns` | Reorder running campaigns | Write, changes existing data | Bulk-reorder running campaigns by public_id. |  |
| `set_default_placement` | Set the default placement | Write, changes existing data | Set a placement as the application's default placement (shown when no other placement matches). |  |
| `set_placement_audiences` | Replace a placement's audiences | Write, changes existing data | Replace the ordered audience-targeting list for a placement. |  |
| `update_audience` | Update an audience | Write, changes existing data | Update an audience's name, vendor_id, targeting definition, and/or category tags. |  |
| `update_campaign` | Update a version 2 campaign | Write, changes existing data | Update a version 2 campaign (Campaigns v2). | C |
| `update_placement` | Update a placement | Write, changes existing data | Update a placement (partial — omitted fields are left untouched, except category_tag_ids, which fully replaces the existing set when sent). |  |

## Users and subscriptions

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_redemption_link` | Create a redemption link | Write | Returns the URL, app deeplinks, and expiry date for an active web2app subscription. |  |
| `create_user_attribute` | Create a custom property | Write | Create a custom property (user-attribute schema definition) on an application. data_type is one of: #&#123;::CustomProperty::DATA_TYPES.join( |  |
| `get_one_time_purchase` | Get a one-time purchase | Read | Show a one-time purchase, including its webhook delivery history. |  |
| `get_subscription` | Get a subscription | Read | Show a subscription, including its webhook delivery history. |  |
| `get_user` | Get a user profile | Read | Show a full end-user profile, including transaction/event history and devices. |  |
| `get_user_attribute` | Get a custom property | Read | Show a single custom property for an application, or a global builtin property. |  |
| `list_one_time_purchases` | List one-time purchases | Read | List one-time purchases for an application (or across every application you can access). |  |
| `list_received_user_attribute_keys` | List received user attribute keys | Read | List the user attribute keys that the client server sent through the server user attributes API for an application. | B |
| `list_subscriptions` | List subscriptions | Read | List subscriptions for an application (or across every application you can access). |  |
| `list_user_attributes` | List custom properties | Read | List custom properties (user-attribute schema definitions) for an application, including global builtin properties available to every app. |  |
| `search_users` | Find a user by ID | Read | Search for an end user by anonymous_id or vendor_id (returns 0 or 1 result). |  |
| `update_user_attribute` | Update a custom property | Write, changes existing data | Update a custom property (partial — omitted fields are left untouched). data_type is one of: #&#123;::CustomProperty::DATA_TYPES.join( |  |

## Custom events

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_custom_event` | Create a custom event | Write | Create a custom event (event-schema definition) on an application. |  |
| `create_custom_event_property` | Create a custom event property | Write | Declare a custom event property on an application. |  |
| `delete_custom_event_property` | Delete a custom event property | Write, changes existing data | Permanently delete a custom event property from an application (and so from every custom event). |  |
| `get_custom_event` | Get a custom event | Read | Show a single custom event for an application. |  |
| `get_custom_event_property` | Get a custom event property | Read | Show a single custom event property of an application. |  |
| `list_custom_event_properties` | List custom event properties | Read | List the custom event properties of an application. |  |
| `list_custom_events` | List custom events | Read | List custom events (event-schema definitions) for an application. |  |
| `update_custom_event` | Update a custom event | Write, changes existing data | Update a custom event (partial — omitted fields are left untouched, except category_tag_ids, which fully replaces the existing set when sent). |  |
| `update_custom_event_property` | Update a custom event property | Write, changes existing data | Update a custom event property (partial — omitted fields are left untouched). data_type is one of: #&#123;::CustomEventProperty::DATA_TYPES.join( |  |

## Dashboards and analytics

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `explain_dashboard` | Explain a dashboard chart | Read | Explain what a dashboard chart counts, how it calculates its values, and how its filters apply. |  |
| `get_dashboard_conversion` | Paywall conversion | Read | Paywall conversion: paywall views and the purchases they led to, from 2024-01-01 onwards. |  |
| `get_dashboard_events` | Server-side event counts by period | Read | Server-side events recorded by Purchasely, counted per period and per event type: the raw layer under every other chart, with the webhook event names. - Returns `&#123;data: &#123;"&lt;period&gt;": &#123;period, Activate: n, SubscriptionStarted: n,... |  |
| `get_dashboard_flow_paths` | Flow paths funnel | Read | Flow-paths funnel for a single application. |  |
| `get_dashboard_mau` | Monthly active users | Read | Monthly active users: app starts and distinct users who started the app, per calendar month, over the rolling 12 months ending today, or over `date_range` when you give one. - Monthly only: takes no `periodicity` or other filter. -... |  |
| `get_dashboard_mrr` | MRR evolution | Read | MRR: monthly recurring revenue as a snapshot on each date, in the app's dashboard currency. - Returns `&#123;data: &#123;mrr: &#123;values: &#123;by_day: [...], by_month: [...]&#125;, variations: []&#125;&#125;&#125;`. `by_day`: one `&#123;period, value&#125;` per period boundary of... |  |
| `get_dashboard_paid_subscription_movements` | Paid subscription movements | Read | Paid subscription movements: for each period, how many PAYING subscriptions (full price or paid offer) entered the paid base and how many left it. - Returns an array of `&#123;period, group_by, group_by_public_id, group_by_name,... |  |
| `get_dashboard_paid_subscription_retention` | Paid subscription retention | Read | Subscription retention: a cohort matrix. |  |
| `get_dashboard_sdk_evolution` | SDK version adoption over time | Read | SDK-version adoption series over time for a single application. |  |
| `get_dashboard_sdk_versions` | SDK versions in use | Read | Current SDK-version breakdown for a single application. |  |
| `get_dashboard_subscription_activations` | Subscription activations | Read | Subscription activations: how many subscriptions started in each period. - Returns an array of `&#123;period, group_by, group_by_public_id, group_by_name, total_activations_count&#125;` rows, one per period (and per `group_by` value when set). -... |  |
| `get_dashboard_subscription_evolution` | Active subscription base | Read | Active subscription base per period. - Returns an array of `&#123;period, group_by, group_by_public_id, group_by_name, count&#125;` rows, one per period (and per `group_by` value when set). - `count`: the number of subscriptions active at the... |  |
| `get_dashboard_subscription_reactivations` | Subscription reactivations | Read | Subscription reactivations: how many subscriptions known to Purchasely regained access in each period after having lost it. - Returns an array of `&#123;period, group_by, group_by_public_id, group_by_name, total_reactivations_count&#125;` rows,... |  |

## Surveys

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `add_survey_answer` | Add an answer to a survey | Write | Add a new answer option to an existing survey. |  |
| `create_survey` | Create a survey | Write | Create a survey and its initial answer options on an application. |  |
| `get_survey` | Get a survey | Read | Show a single survey for an application. |  |
| `get_survey_results` | Get survey results | Read | Aggregated results for a survey: answer distribution and total presentation views. |  |
| `list_surveys` | List surveys | Read | List surveys for an application. |  |

## Webhooks

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `get_webhook_delivery` | Get webhook delivery details | Read | Show the webhook delivery history/log for a single event. |  |
| `get_webhook_settings` | Get webhook event settings | Read | Show the per-event webhook delivery toggle config for an application. |  |
| `list_user_webhook_deliveries` | List webhook deliveries for a user | Read | List webhook delivery events for a user. |  |

## Apple retention messages

| Tool | Title | Access | Description | Note |
| :-- | :-- | :-- | :-- | :-- |
| `create_retention_audience` | Create a retention audience | Write | Create a retention audience: subscription-state criteria (has active subscription, plan, status, started/renewal dates, offer type, promotional offer) evaluated at Apple's cancel moment. |  |
| `create_retention_message` | Create a retention message | Write | Create an Apple retention message with all its locales in one request (one Apple message per locale, uploaded immediately; PENDING Apple review in PRODUCTION, auto-approved in SANDBOX). |  |
| `create_retention_targeting_rule` | Create a retention targeting rule | Write | Create a retention targeting rule: when the audience matches at Apple's cancel moment, show the message (MESSAGE), attach a promotional offer (PROMOTIONAL_OFFER, promo_offer_id required) or propose a switch to another plan... |  |
| `delete_retention_audience` | Delete a retention audience | Write, changes existing data | Delete a retention audience. |  |
| `delete_retention_targeting_rule` | Delete a retention targeting rule | Write, changes existing data | Delete a retention targeting rule. |  |
| `get_retention_app_store_report` | Get the Apple retention report | Read | Apple's own App Store "Retention Messaging" report for an application, ingested nightly from App Store Connect (production only; Apple completes each day within about four days). |  |
| `get_retention_message` | Get a retention message | Read | Show one Apple retention message of an application, every locale's content and approval status included. |  |
| `get_retention_setup` | Get the retention messaging setup | Read | Show the retention messaging setup of an application: eligibility (In-App Purchase key + App Store app id on the iOS platform), the realtime URL and when it was registered with Apple per environment, the sandbox performance test, and... |  |
| `list_retention_audiences` | List retention audiences | Read | List the retention audiences of an application (subscription-state audiences used by retention targeting rules; separate from SDK audiences). |  |
| `list_retention_images` | List retention images | Read | List the Apple retention images of an application's App Store app (FULL_SIZE hero banners and BULLET_POINT icons) with their approval status, display URL and the messages referencing them. |  |
| `list_retention_messages` | List retention messages | Read | List the Apple retention messages of an application's App Store app: name, vendor_id, environment, per-locale approval status, default products, and whether the message carries an image (has_image). |  |
| `list_retention_targeting_rules` | List retention targeting rules | Read | List the retention targeting rules of an application (audience → MESSAGE \| PROMOTIONAL_OFFER \| ALTERNATE_PLAN), ordered by environment then priority: at Apple's cancel moment the first active rule whose audience matches wins. |  |
| `reorder_retention_targeting_rules` | Reorder retention targeting rules | Write, changes existing data | Reorder retention targeting rules by public_id: each entry sets a rule's priority (1 evaluated first, per environment). |  |
| `update_retention_audience` | Update a retention audience | Write, changes existing data | Update a retention audience (partial: omitted fields are left untouched). |  |
| `update_retention_targeting_rule` | Update a retention targeting rule | Write, changes existing data | Update a retention targeting rule (partial: omitted fields are left untouched). promo_offer_id or plan_id as null clears them when the response_type changes. |  |
