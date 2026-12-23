---
title: Cordova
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

We rely on [NPM](https://www.npmjs.com/package/@purchasely/cordova-plugin-purchasely) to distribute our Cordova SDK

## Main dependency

```shell
cordova plugin add @purchasely/cordova-plugin-purchasely@6.4.0
```

On iOS, the Purchasely SDK comes from **Swift Package Manager**. Use `cordova-ios` 8 or later. An older version uses CocoaPods, where the last version of the Purchasely SDK is 6.3.0, so the installation does not find 6.4.0.

Don't forget to change the minimum OS versions to match Purchasely requirements (iOS 13.4 / Android 23)

```xml iOS
<!-- config.xml -->
<platform name="ios">
  <preference name="deployment-target" value="13.4" />
</platform>
```
```groovy Android
// Edit file android/build.gradle
buildscript {
    ext {
        minSdkVersion = 23 //min version must not be below 23
        compileSdkVersion = 36
        targetSdkVersion = 35
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}
```

## Android setup

We do not include a store by default in our SDK; with Android you can choose to use Google and/or Huawei and/or Amazon.\
See below to add the store you want to use

> 📘 Versioning
>
> All your dependencies **must** always be at the **same version** for example
>
> ```json package.json
> "dependencies": {
>   "@purchasely/cordova-plugin-purchasely": "6.4.0",
>   "@purchasely/cordova-plugin-purchasely-google": "6.4.0"
> },
> ```

## Google Play Billing

To add Google as a store, you can use our NPM dependency

```shell
cordova plugin add @purchasely/cordova-plugin-purchasely-google@6.4.0
```

Then you must add Google in the list of stores

```javascript Cordova
Purchasely.start(
    '<<X-API-KEY>>',
    ['Google'],
    false, // false for StoreKit 2 (recommended), true for StoreKit 1
    null, // user id if user is connected
    Purchasely.LogLevel.DEBUG, // set to ERROR in production
    Purchasely.RunningMode.full, // ⚠️ v6 default is Observer — set .full to handle purchases
    (isConfigured) => {},
    (error) => { console.error(error); }
);
```

<CordovaSDKInstallation />