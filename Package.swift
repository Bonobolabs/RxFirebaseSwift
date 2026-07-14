// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "RxFirebase",
    platforms: [
        .iOS(.v15), .macOS(.v12), .watchOS(.v8)
    ],
    products: [
        .library(
            name: "RxFirebase",
            targets: ["RxFirebase"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/firebase/firebase-ios-sdk.git",
            from: "12.0.0"
        ),
        .package(
            url: "https://github.com/ReactiveX/RxSwift.git",
            from: "6.0.0"
        )
    ],
    targets: [
        .target(
            name: "RxFirebase",
            dependencies: [
                .product(
                    name: "FirebaseAuth",
                    package: "firebase-ios-sdk"
                ),
                .product(
                    name: "FirebaseDatabase",
                    package: "firebase-ios-sdk"
                ),
                .product(
                    name: "FirebaseFirestore",
                    package: "firebase-ios-sdk"
                ),
                .product(
                    name: "FirebaseFunctions",
                    package: "firebase-ios-sdk"
                ),
                .product(
                    name: "FirebaseRemoteConfig",
                    package: "firebase-ios-sdk"
                ),
                .product(
                    name: "FirebaseStorage",
                    package: "firebase-ios-sdk"
                ),
                .product(
                    name: "RxSwift",
                    package: "RxSwift"
                ),
                .product(
                    name: "RxCocoa",
                    package: "RxSwift"
                )
            ],
            path: "Sources",
            exclude: ["Core"]
        ),
        .testTarget(
            name: "RxFirebaseTests",
            dependencies: ["RxFirebase"],
            path: "Tests/RxFirebaseSwiftTests"
        ),
    ],
    swiftLanguageVersions: [.v5]
)
