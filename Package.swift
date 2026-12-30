// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationLingYeAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationLingYeAdapter",
            targets: ["TPNMediationLingYeAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.45"),
        .package(url: "https://gitee.com/XJCode250323489/LYAdMobSDK.git", exact: "3.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkLingYeAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkLingYeAdapter/30000.2.0/AnyThinkLingYeAdapter-30000.2.0.zip",
            checksum: "13bb8002aa405599705801cb256f73ffa6b6ed289254752e7777e1a5965dab93"
        ),
        .target(
            name: "TPNMediationLingYeAdapterTarget",
            dependencies: [
                "AnyThinkLingYeAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "LYAdMobSDK", package: "LYAdMobSDK")
            ],
            path: "Sources/TPNMediationLingYeAdapterTarget"
        )
    ]
)
