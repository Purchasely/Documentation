---
title: Flutter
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
We rely on [Pub.dev](https://pub.dev/packages/purchasely_flutter/install) to distribute our Flutter SDK

# Main dependency

```shell
flutter pub add purchasely_flutter:6.4.0
```

On iOS, the Purchasely SDK comes from **Swift Package Manager**. Flutter uses it by default from version 3.44. Do not turn it off: the last version of the Purchasely SDK on CocoaPods is 6.3.0, so `pod install` does not find 6.4.0.

Don't forget to change the minimum OS versions to match Purchasely requirements (iOS 13.4 / Android 23)

```shell iOS
# In Xcode, set Minimum Deployments of the Runner target to iOS 13.4.
# Before Flutter 3.44, also turn on Swift Package Manager:
flutter config --enable-swift-package-manager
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

We do include a store by default in our SDK, with Android you can choose to use Google and/or Huawei and/or Amazon.  
See below to add the store you want to use

> 📘 Versioning
>
> All your dependencies **must** always be at the **exact same version**. Pin each package to `6.4.0` — do not use a floating range (`^6.4.0`, `6.+`, …).
>
> ```yaml pubspec.yaml
> dependencies:
>   purchasely_flutter: 6.4.0
>   purchasely_google: 6.4.0
>   purchasely_android_player: 6.4.0
> ```

<br />

## Video Player

A video player is not provided by default on Android to avoid conflict with another dependency you may have  
We provide one in an external dependency that is detected and handled automatically

```shell
flutter pub add purchasely_android_player:6.4.0
```

<br />
