# Consumer Graph Fixture

This package reproduces consumer-graph resolution and build behavior that does not appear when building `mlx-audio-swift` alone.

It depends on:

- the local package via `.package(path: "../..")`
- `swift-transformers`
- `mlx-swift-lm`

Build it locally with:

```sh
swift build --package-path Integration/ConsumerGraphFixture
```

That is also the CI regression-check command. The executable target imports `MLXAudioCodecs`, `MLXLMCommon`, `Hub`, and `Tokenizers` to stress the shared dependency graph.
