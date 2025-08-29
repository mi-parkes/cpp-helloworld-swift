// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "cppHW",
    products: [
        .library(
            name: "cppHW",
            targets: ["cppHW"]
        ),
    ],
    targets: [
        .target(
            name: "cppHW",
            path: "Sources/cppHW",
            sources: ["HelloWorld.cpp"],
            cxxSettings: [
                .headerSearchPath("include")
            ],
            swiftSettings: [
                .interoperabilityMode(.Cxx)
            ]
        )
    ]
)
