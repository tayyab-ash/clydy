// swift-tools-version:5.7
import PackageDescription

// SwiftPM is here for editing and fast incremental builds (`swift build`, or open the
// folder in Xcode). It produces a bare executable only — to get the real `.app` bundle
// (Info.plist, LSUIElement, the icon), use ./build.sh.
let package = Package(
    name: "Clydy",
    platforms: [.macOS(.v10_15)],
    targets: [
        .executableTarget(
            name: "Clydy",
            path: "Sources"
        )
    ]
)
