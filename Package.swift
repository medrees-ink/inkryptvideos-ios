// swift-tools-version:5.9
import PackageDescription

// MARK: - Release coordinates
//
// These two values are rewritten automatically by `build.sh` on every release.
//   • `version`  selects the Git tag / GitHub release whose asset we download.
//   • `checksum` is the SHA-256 of InkryptVideos.xcframework.zip, produced by
//     `swift package compute-checksum`.
//
// After build.sh updates them, commit Package.swift and push the matching tag.
let version = "0.9.0"
let checksum = "c84ee789b0ec21e0e4c5ac21dd9b0a7ae9d6edd66a93f6ebb3e9222a26dafd20"

let package = Package(
    name: "InkryptVideos",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "InkryptVideos",
            targets: ["InkryptVideos"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "InkryptVideos",
            // The asset is hosted on a GitHub release. On GitHub, release-asset
            // visibility follows the repo: this repo must be PUBLIC for SwiftPM to
            // download the asset anonymously. The download filename must be exactly
            // InkryptVideos.xcframework.zip for this URL to resolve.
            url: "https://github.com/medrees-ink/inkryptvideos-ios/releases/download/\(version)/InkryptVideos.xcframework.zip",
            checksum: checksum
        )
    ]
)
