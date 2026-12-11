# MetaCased

`@MetaCased` gives a Swift enum a nested `Kind` enum and a `kind` property. Each case in `Kind` has the same name as the original case and carries no associated values.

## Why use it?

A download state machine might store progress while a transfer is running and an error message when it fails. A retry button only needs to know which state it’s in. Give that button a `Download.Kind`, and it can make the decision without unpacking progress or inventing an error message.

```swift
import MetaCased

@MetaCased
enum Download {
    case queued
    case downloading(progress: Double)
    case failed(String)
}

func canRetry(_ kind: Download.Kind) -> Bool {
    kind == .failed
}

let state = Download.failed("Connection lost")
canRetry(state.kind)  // true
```

The macro generates `Download.Kind.queued`, `.downloading`, and `.failed`. Both `Download.downloading(progress: 0.1).kind` and `Download.downloading(progress: 0.9).kind` evaluate to `.downloading`. You can still switch on the original `Download` value when you need its payload.

[Read the story behind MetaCased](https://www.mbobpro.com/blog/metacased).

## Installation

Use **Swift 6.4 or later**. The repository is private, so your Git client or Xcode account needs read access.

**In Xcode**, choose **File → Add Package Dependencies**, enter `https://github.com/chih98/metacased.git`, and select the **MetaCased** library for your app target. Use **Up to Next Major Version** starting at **1.0.0**.

**In Package.swift**, add the dependency to your package:

```swift
.package(url: "https://github.com/chih98/metacased.git", from: "1.0.0")
```

Then add the library to the target that uses the macro:

```swift
.target(
    name: "MyFeature",
    dependencies: [.product(name: "MetaCased", package: "metacased")]
)
```

The package declares minimum deployment targets of macOS 12, iOS 15, Mac Catalyst 15, tvOS 15, and watchOS 10.
