// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MKKeyboard",
    platforms: [.iOS(.v16)],
    products: [.library(name: "MKKeyboard", targets: ["MKKeyboard"])],
    dependencies: [
        .package(url: "https://github.com/hackiftekhar/IQKeyboardManager.git", from: "8.0.3"),
        .package(url: "https://github.com/hackiftekhar/IQKeyboardToolbarManager.git", from: "1.1.6")
    ],
    targets: [
        .target(name: "MKKeyboard", dependencies: [
            .product(name: "IQKeyboardManagerSwift", package: "IQKeyboardManager"),
            .product(name: "IQKeyboardToolbarManager", package: "IQKeyboardToolbarManager")
        ])
    ]
)
