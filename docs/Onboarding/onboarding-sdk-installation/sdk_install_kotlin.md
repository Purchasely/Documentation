---
title: Kotlin
excerpt: ''
deprecated: false
hidden: true
metadata:
  title: ''
  description: ''
  robots: index
next:
  description: ''
---
<Callout icon="🤖" theme="default">
  ### AI

  Let your AI coding assistant install the SDK. Install the [Purchasely CLI](https://docs.purchasely.com/docs/cli) and its Purchasely skills, then run the `purchasely-integrate` skill (`/purchasely:integrate` in Claude Code).
</Callout>

## Requirements

* minSdkVersion: 23
* compileSdkVersion: 36
* Kotlin: 1.8.+
* Gradle 7.+
* Android Gradle Plugin: 4.+
* JDK 17

We rely on [Maven](https://central.sonatype.com/search?q=io.purchasely) to distribute our Android so make sure you are fetching your dependencies from Maven Central

```groovy build.gradle
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}
```

## Core dependency

This is the main and required dependency to make Purchasely work

`implementation 'io.purchasely:core:6.4.1'`

This dependency contains everything you need to make purchasely run **except** the store and player

> 📘 Versioning
>
> All your dependencies **must** always be at the **same version** for example
>
> ```Text project/app/build.gradle
> implementation 'io.purchasely:core:6.4.1'
> implementation 'io.purchasely:google-play:6.4.1'
> implementation 'io.purchasely:player:6.4.1'
> ```

## Google Play Billing

Our SDK integrates Google Play Billing Library version 9.2.1 from SDK 6.4.1 (9.1.0 in SDK 6.3.0 and 6.4.0). You must not use with your project another dependency with an older version.

`implementation 'io.purchasely:google-play:6.4.1'`

This dependency contains the class `GoogleStore` that you must add to `Purchasely.Builder` to be used by the SDK

## Video Player

If you have videos in your paywall, you must provide a video player to play them.\
Purchasely core dependency does not include a video player to avoid dependency conflicts, specifically with [Media3 Exoplayer](https://developer.android.com/guide/topics/media/exoplayer)

We do provide a player dependency which will be detected automatically by our SDK if you do not have a video player in your application\
`implementation 'io.purchasely:player:6.4.1'`

If you already have your own player that support HLS video, you can also provide your own player view, more information in [Displaying a video on Android](display-video-on-android)

<AndroidSdkInstallation />