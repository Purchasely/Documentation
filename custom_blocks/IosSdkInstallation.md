---
name: ios sdk installation
---
13.4 or superior is required to install Purchasely iOS SDK

**Swift Package Manager**\
You can integrate Purchasely as a Swift package by adding the following URL to the public package repository that you can add in Xcode:\
`https://github.com/Purchasely/Purchasely-iOS`

Select the exact version `6.4.0`.

> 📘 Do you still use CocoaPods?
>
> Move to Swift Package Manager to get the new versions. CocoaPods has accepted no new version since December 2, 2026, so 6.3.0 is the last version of the Purchasely SDK there. Remove `pod 'Purchasely'` from your `Podfile`, run `pod install`, then add the package with the URL above.
