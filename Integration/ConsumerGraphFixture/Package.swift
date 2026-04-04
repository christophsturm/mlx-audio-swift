// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "ConsumerGraphFixture",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "ConsumerGraphFixture", targets: ["ConsumerGraphFixture"]),
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/huggingface/swift-transformers.git", exact: "1.1.6"),
        .package(url: "https://github.com/ml-explore/mlx-swift-lm.git", exact: "2.30.3"),
    ],
    targets: [
        .executableTarget(
            name: "ConsumerGraphFixture",
            dependencies: [
                .product(name: "MLXAudioCodecs", package: "mlx-audio-swift"),
                .product(name: "MLXLMCommon", package: "mlx-swift-lm"),
                .product(name: "Hub", package: "swift-transformers"),
                .product(name: "Tokenizers", package: "swift-transformers"),
            ]
        ),
    ]
)
