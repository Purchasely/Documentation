---
title: React Native
deprecated: false
hidden: false
metadata:
  robots: index
next:
  pages:
    - slug: sdk-initialization
      title: SDK initialization
      type: basic
---
We rely on [NPM](https://www.npmjs.com/package/react-native-purchasely) to distribute our React Native SDK

# Main dependency

```shell
npm install react-native-purchasely@6.4.0 --save
```

On iOS, the Purchasely SDK comes from **Swift Package Manager**. `pod install` (CocoaPods 1.13 or later) adds it for you. Do not add `pod 'Purchasely'` or the `Purchasely-iOS` package yourself.

Don't forget to change the minimum OS versions to match Purchasely requirements (iOS 15.1 / Android minSdk 23)

```ruby iOS
# ios/Podfile
platform :ios, '15.1'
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
        mavenCentral()
    }
}
```

# Android setup

We do include a store by default in our SDK, with Android you can choose to use Google and/or Huawei and/or Amazon.<br />See below to add the store you want to use

<Callout icon="📘" theme="info">
  ### Versioning

  All your dependencies **must** always be at the **same version** for example

  ```json package.json
  "dependencies": {
    "react-native-purchasely": "6.4.0",
    "@purchasely/react-native-purchasely-google": "6.4.0",
    "@purchasely/react-native-purchasely-android-player": "6.4.0",
  },
  ```
</Callout>

<br />

## Video Player

A video player is not provided by default on Android to avoid conflict with another dependency you may have<br />We provide one in an external dependency that is detected and handled automatically

```shell
npm install @purchasely/react-native-purchasely-android-player@6.4.0 --save
```

<br />
