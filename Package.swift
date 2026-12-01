// swift-tools-version: 5.9
// MetaMap iOS SDK — Swift Package Manager manifest.
//
// This manifest lives alongside MetaMapSDK.podspec so that the same git tag
// (e.g. 3.23.33) serves both CocoaPods and Swift Package Manager consumers.
//
// SPM usage (consumer side):
//
//   dependencies: [
//       .package(
//           url: "https://github.com/GetMetaMap/metamap-ios-sdk.git",
//           from: "3.23.33"
//       )
//   ]
//
//   // then in the target:
//   .product(name: "MetaMapSDK", package: "metamap-ios-sdk")
//
// In Xcode: File ▸ Add Package Dependencies… ▸
//   https://github.com/GetMetaMap/metamap-ios-sdk.git
//
// Minimum iOS version is kept in sync with the xcframework's MinimumOSVersion
// (currently 15.6) and MetaMapSDK.podspec's `s.platform`.
//
// ───────────────────────────────────────────────────────────────────────────
//  Why IncdOnboarding.xcframework is bundled here (and NOT fetched via SPM)
// ───────────────────────────────────────────────────────────────────────────
// Incode publishes an SPM distribution at
//   https://github.com/Incode-Technologies-Example-Repos/IncdDistributionSPM
// but that repository is PRIVATE. Consuming it via SPM would force every
// MetaMap SDK customer to:
//   1. Have a GitHub account,
//   2. Obtain a PAT with `repo` scope,
//   3. Be invited by Incode to the Incode-Technologies-Example-Repos org,
//   4. Register that PAT in Xcode ▸ Settings ▸ Accounts.
//
// That is unacceptable for our customers — Incode is an implementation
// detail of MetaMapSDK, not a dependency the customer should know about.
//
// Therefore `IncdOnboarding.xcframework` is committed into THIS repo and
// bundled as a local binary target below, matching exactly what the CocoaPod
// does via `s.vendored_frameworks`. Do not replace this with an SPM
// dependency on `IncdDistributionSPM` unless/until Incode makes that repo
// public.
//
// To update the bundled Incode version: get the new xcframework from Incode
// (via your existing internal/authenticated channel), replace
// `IncdOnboarding.xcframework/` here, commit, and tag — the same workflow
// you already use for CocoaPods releases.
// ───────────────────────────────────────────────────────────────────────────

import PackageDescription

let package = Package(
    name: "MetaMapSDK",
    platforms: [
        .iOS("15.6")
    ],
    products: [
        // Single umbrella product. Linking this gives the consumer both the
        // MetaMap SDK and the bundled Incode onboarding framework — matching
        // exactly what the CocoaPods `vendored_frameworks` list delivers today.
        .library(
            name: "MetaMapSDK",
            targets: [
                "MetaMapSDK",
                "IncdOnboarding"
            ]
        )
    ],
    targets: [
        .binaryTarget(
            name: "MetaMapSDK",
            path: "MetaMapSDK.xcframework"
        ),
        .binaryTarget(
            name: "IncdOnboarding",
            path: "IncdOnboarding.xcframework"
        )
    ]
)
