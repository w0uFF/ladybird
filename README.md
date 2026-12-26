The ladybird team already has a windows native port working in their dev build they will release it to public soon, so I stopped this project. 


# Ladybird — Windows Port

> [!NOTE]
> This is an unofficial fork of [Ladybird](https://github.com/LadybirdBrowser/ladybird), maintained solely to work on its native Windows port. It is not a separate browser project or an official Windows release.

**Original project:** [LadybirdBrowser/ladybird](https://github.com/LadybirdBrowser/ladybird) · [ladybird.org](https://ladybird.org)

Our focus is native Windows 11 x64 compilation, compatibility, stability, testing and distribution, without replacing Ladybird's independent browser engine or requiring WSL2. We aim to keep changes minimal and aligned with upstream. Native Windows builds remain experimental.

- [Windows development baseline and build instructions](Documentation/WindowsForkBaseline.md)
- [Windows build and verification status](https://github.com/w0uFF/ladybird/actions)
- [Upstream Windows support tracking issue](https://github.com/LadybirdBrowser/ladybird/issues/38)

The `master` branch is kept as a clean upstream mirror; Windows-specific development takes place on `windows-dev`.

### Automatic upstream synchronization

This fork automatically checks the official [Ladybird repository](https://github.com/LadybirdBrowser/ladybird) every hour and synchronizes new upstream commits into `master`, then integrates them into `windows-dev` while preserving our Windows-specific changes. Merge conflicts stop integration for manual review. Only commits that pass the native Windows build and regression tests are eligible for promotion to `windows-stable`. Synchronization is scheduled rather than instantaneous.

[Upstream synchronization and Windows CI workflow](https://github.com/w0uFF/ladybird/actions/workflows/windows-upstream-sync.yml)

---

## About Ladybird (upstream)

[Ladybird](https://ladybird.org) is a truly independent web browser, using a novel engine based on web standards.

> [!IMPORTANT]
> Ladybird is alpha software, so some websites won’t work, and it will crash sometimes.
> When that happens, tell us! You can report a broken site from inside the browser.
> After a crash, you can read the crash report and decide whether to send it.
> Our [privacy policy](https://ladybird.org/privacy/) has the details.

## Features

We aim to build a complete, usable browser for the modern web.

Ladybird uses a [multi-process architecture](Documentation/ProcessArchitecture.md) with a main UI process,
WebContent renderer processes, and helper processes for tasks such as networking, image decoding, compositing and media.

Documents from different sites run in separate renderer processes, each sandboxed from the rest of the system.
Image decoding and network connections are done out of process, separately for each site, to be more robust against
malicious content.

At the moment, many core library support components are inherited from SerenityOS:

- LibWeb: Web rendering engine
- LibJS: JavaScript engine
- LibWasm: WebAssembly implementation
- LibCrypto/LibTLS: Cryptography primitives and Transport Layer Security
- LibHTTP: HTTP/1.1 client
- LibGfx: 2D Graphics Library, Image Decoding and Rendering
- LibUnicode: Unicode and locale support
- LibMedia: Audio and video playback
- LibCore: Event loop, OS abstraction layer
- LibIPC: Inter-process communication

## How do I run this?

Download the alpha release for Linux or macOS from [ladybird.org](https://ladybird.org/download/).

To build it yourself, see the [build instructions](Documentation/BuildInstructionsLadybird.md).

Ladybird runs on Linux, macOS, Windows (with WSL2), and many other \*Nixes.

## How do I read the documentation?

Code-related documentation can be found in the [documentation](Documentation/) folder.

## Get in touch and participate!

Join [our Discord server](https://discord.gg/nvfjVJ4Svh) to participate in issue and development discussions.

Please read [Getting involved with Ladybird](Documentation/GettingStartedContributing.md) if you're new to Ladybird and want to help.

Before opening an issue, please see the [issue policy](CONTRIBUTING.md#issue-policy) and the [detailed issue-reporting guidelines](ISSUES.md).

The project participation guidelines can be found in [`CONTRIBUTING.md`](CONTRIBUTING.md).

## License

Ladybird is licensed under a 2-clause BSD license.
