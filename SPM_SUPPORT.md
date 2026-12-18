# XYZVCX — SPM support

<!-- SPM-SUPPORT-BEGIN -->
## Swift Package Manager / SPM 支持

- iOS / iPadOS 18.0+; Swift 6 language mode; Swift tools 6.0+.
- Verified: Xcode 27.3, Swift 6.4.4, iOS 27.3 SDK, generic iOS Simulator build targeting iOS 18.0, including nine-package joint build on 2026-12-18.
- Branch: `main` (not a stable release tag).
- Xcode: File > Add Package Dependencies > `https://github.com/brandy2015/XYZVCX.git` > Branch `main` > product `XYZVCX`.
- Swift package dependency: `.package(url: "https://github.com/brandy2015/XYZVCX.git", branch: "main")`.
- Target dependency: `.product(name: "XYZVCX", package: "XYZVCX")`.
- Import: `import XYZVCX`.
- Do not link the CocoaPods copy of this package or its shared dependencies alongside SPM. Keep application Package.resolved under version control.
- The iOS 18 runtime and physical devices have not been verified. See [SPM support](SPM_SUPPORT.md).
<!-- SPM-SUPPORT-END -->

## Manifest / 依赖与资源声明

```swift
// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "XYZVCX",
    platforms: [.iOS(.v18)],
    products: [.library(name: "XYZVCX", targets: ["XYZVCX"])],
    dependencies: [],
    targets: [
        .target(name: "XYZVCX", dependencies: [], path: "XYZVCX/Source")
    ],
    swiftLanguageModes: [.v6]
)
```

## Verification / 验证

Run `swift package dump-package` to inspect the manifest. Build an iOS consumer with `xcodebuild -scheme <consumer-scheme> -destination 'generic/platform=iOS Simulator' IPHONEOS_DEPLOYMENT_TARGET=18.0 build`. UIKit packages are not validated by macOS `swift build`. Test public APIs, resource loading and device permissions in the consuming app.

## Migration / 迁移

Remove overlapping Pods only after mapping the dependency graph; preserve the original lockfile and use a separate migration branch. Do not raise the application deployment target without approval.

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZVCX/tree/4a4c2fe6d9bf3d275f6c16a448f9f3c9fbfac769). No CocoaPods release is part of this cutover.
