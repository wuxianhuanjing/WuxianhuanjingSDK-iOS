// swift-tools-version: 6.2
//
//  Package.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import PackageDescription

let package = Package(
    name: "WuxianhuanjingSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "WuxianhuanjingSDK", targets: ["WuxianhuanjingSDK"])
    ],
    dependencies: [
        .package(url: "https://github.com/AgoraIO/AgoraRtcEngine_iOS.git", exact: "4.6.4")
    ],
    targets: [
        .target(
            name: "WuxianhuanjingSDK",
            dependencies: [
                .product(name: "RtcBasic", package: "AgoraRtcEngine_iOS"),
                "QCloudCore",
                "QCloudCOSXML"
            ],
            path: "Sources/WuxianhuanjingSDK"
        ),
        .binaryTarget(
            name: "QCloudCore",
            url: "https://wuxianhuanjing.oss-cn-shenzhen.aliyuncs.com/sdk/ios/deps/v2/QCloudCore-6.5.7.xcframework.zip",
            checksum: "cd9392539e71c8039d991273fdfbb8c9b05f122065f71b76b4f9432337ca79e2"
        ),
        .binaryTarget(
            name: "QCloudCOSXML",
            url: "https://wuxianhuanjing.oss-cn-shenzhen.aliyuncs.com/sdk/ios/deps/v2/QCloudCOSXML-6.5.7.xcframework.zip",
            checksum: "9254ad67d9b83cce131f7ec69db411529c6bfe904ee9bda2375a42bfe353a071"
        )
    ]
)
