// swift-tools-version: 6.1
import PackageDescription

let version = "3.7.3"
let checksum = "da3af7af31bd1c6550b6cf521a0723642528cc37b600e4dcbbfb791d7bcf8c82" // Run: swift package compute-checksum MobileVLCKit-<version>.zip

let package = Package(
    name: "MobileVLCKit",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "MobileVLCKit",
            targets: ["MobileVLCKit"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "MobileVLCKit",
            url: "https://github.com/rbrovko/MobileVLCKit-SPM/releases/download/\(version)/MobileVLCKit-\(version).zip",
            checksum: checksum
        )
    ]
)
