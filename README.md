# cpp-helloworld-swift

This Swift Package provides a seamless, idiomatic Swift interface for the [cppHW](https://github.com/mi-parkes/cpp-cpp-helloworld-swift) C++ library. It leverages Swift's C++ interoperability to directly expose the C++ functions and classes, allowing you to use them natively in your Swift projects.

## Features

* **Direct Interoperability:** Use the C++ library types and functions directly in Swift without an Objective-C bridging header.
* **Swift Package Manager Support:** Easily integrate the library into your project by adding it as a Swift Package dependency.
* **Idiomatic Swift API:** The C++ API is automatically imported as familiar Swift types, making it easy to use.

## Requirements

* iOS 13.0+ / macOS 10.15+ / tvOS 13.0+ / watchOS 6.0+
* Swift 5.9+
* Xcode 15+

## Installation

You can add `cpp-helloworld-swift` to your project using Swift Package Manager.

1.  In Xcode, open your project's `File` menu and select `Add Packages...`.
2.  Enter the repository URL: `https://github.com/mi-parkes/cpp-helloworld-swift.git`
3.  Choose the version and add the package.

Alternatively, you can add it to your `Package.swift` file's dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/mi-parkes/cpp-helloworld-swift.git", from: "1.0.0")
]
````

## Usage

To get started, simply import the module and call the C++ functions as if they were native Swift.

```swift
import cppHW

func helloFromCpp() -> String {
    var hw:HelloWorld=HelloWorld()
    return String(hw.sayHello())
}

print(helloFromCpp())
```
