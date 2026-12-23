// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "IDentityLiteSDK",
    platforms: [
        .iOS("15.6")
    ],
    products: [
        .library(name: "IDentityLiteSDK", targets: ["IDentityLiteSDKTarget"]),
        .library(name: "IDentityLiteModels", targets: ["IDentityLiteModelsTarget"]),
        .library(name: "SignatureCaptureLiteSDK", targets: ["SignatureCaptureLiteSDKTarget"]),
        .library(name: "VoiceCaptureLiteSDK", targets: ["VoiceCaptureLiteSDKTarget"]),
        .library(name: "FingerPrintCaptureLiteSDK", targets: ["FingerPrintCaptureLiteSDKTarget"])
    ],
    targets: [
        // These targets link the binary frameworks and the external dependencies together.
        .target(
            name: "IDentityLiteSDKTarget",
            dependencies: [
                "IDentityLiteSDK",
                "IDCaptureLite",
                "SelfieCaptureLite"
            ],
            path: "Sources/IDentityLite"
        ),
        .target(
            name: "IDentityLiteModelsTarget",
            dependencies: ["IDentityLiteModels"],
            path: "Sources/IDentityLiteModels"
        ),
        .target(
            name: "SignatureCaptureLiteSDKTarget",
            dependencies: ["SignatureCaptureLite"],
            path: "Sources/SignatureCaptureLite"
        ),
        .target(
            name: "VoiceCaptureLiteSDKTarget",
            dependencies: ["VoiceCaptureLite"],
            path: "Sources/VoiceCaptureLite"
        ),
        .target(
            name: "FingerPrintCaptureLiteSDKTarget",
            dependencies: ["FingerPrintCaptureLite"],
            path: "Sources/FingerPrintCaptureLite"
        ),

        // --- Binary Targets (Lite) ---
        .binaryTarget(name: "IDentityLiteSDK", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/IDentityLiteSDK.zip", checksum: "cc87f3707b1bfd0a534a7528e2116835809d62fd8e155eb7cef6077584bb9330"),
        .binaryTarget(name: "IDCaptureLite", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/IDCaptureLite.zip", checksum: "93a1c13593e160dced0c7a6b424edd8c6dd23fb36a60069535e9274c125ac3b3"),
        .binaryTarget(name: "SelfieCaptureLite", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/SelfieCaptureLite.zip", checksum: "f5ab1413a9b9a200d4ad3d6a5e0ccc007c41cbda4f910693dfd55c0652849c28"),
        .binaryTarget(name: "IDentityLiteModels", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/IDentityLiteModels.zip", checksum: "a2e9be7ec5910b1b3bbff94067503ef07e9f53e3babf960062b3dd19e94daaef"),
        .binaryTarget(name: "SignatureCaptureLite", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/SignatureCaptureLite.zip", checksum: "97410e8d2de1f974df8c9680448a36c27bf4bcf7618bd7b9edb64891e15aa997"),
        .binaryTarget(name: "VoiceCaptureLite", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/VoiceCaptureLite.zip", checksum: "787a34b92fa96706bef707fe4dcd1f052fa68c25693cef9e1f1e6176498aff9c"),
        .binaryTarget(name: "FingerPrintCaptureLite", url: "https://github.com/idmission/ios-sdk-releases/releases/download/lite-11.1.25.2.1/FingerPrintCaptureLite.zip", checksum: "a4509a23c36ed00ac98e34b04a57b1d2ffe5d84cf4d7a7a01833412ed4b3a9c9")
    ]
)
