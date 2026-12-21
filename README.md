# Neko Launcher for iOS

Neko Launcher is an unofficial iOS launcher for Minecraft: Java Edition, based on [Taylen27/Amethyst-iOS](https://github.com/Taylen27/Amethyst-iOS). This project is independent and is not affiliated with Mojang or Microsoft.

## Beta builds

Push a tag named `beta-*` (for example, `beta-0.1`) to build an iOS IPA and publish it as a GitHub prerelease. The workflow can also be started manually from the **Actions** tab; manual runs upload the IPA as a workflow artifact.

Beta builds are experimental. Install only on devices you control and use a trusted sideloading method.

## Building locally

Building requires macOS, Xcode with the iOS SDK, CMake, GNU Make, `ldid`, and JDK 8. After installing dependencies and initializing submodules, run:

```sh
gmake package PLATFORM=2 VERSION=0.1 RELEASE=1 SDKPATH="$(xcrun --sdk iphoneos --show-sdk-path)"
```

The IPA is written to `artifacts/`. It is not signed with a personal Apple developer certificate; sign it with your sideloading tool.

## License and credits

Neko Launcher is licensed under GPL-3.0. It is based on the Amethyst iOS project and includes components with their own licenses; see `LICENSE` and the upstream project for details.
