# Windows fork — P0 baseline

Status: experimental; native build and runtime verification pending.

Upstream: https://github.com/LadybirdBrowser/ladybird
Baseline: `73037a8baea0c415ad1d796a01180d6b717e6267` (2026-12-09)
Target: native Windows 11 x64, Clang-cl, existing Qt frontend and Ladybird engine. No WSL dependency.

Keep `master` aligned with upstream. Make fork-specific changes on `windows-dev`; do not change engine code until an unmodified native baseline is verified.

## Local baseline

Install Visual Studio C++ desktop tools with Windows SDK, Clang-cl (upstream minimum 19), Git, Python, CMake 3.30+, Ninja, NASM, Rust via rustup and pkg-config (`choco install pkgconfiglite -y`). See [upstream instructions](BuildInstructionsLadybird.md). Use upstream dependency handling; Qt 6.10+ is required. Run in an x64 Visual Studio developer environment:

```bat
git clone --branch windows-dev https://github.com/w0uFF/ladybird.git
cd ladybird
py Meta\ladybird.py build --preset Release --jobs 6
py Meta\ladybird.py run --preset Release --no-build
```

The job limit is a conservative starting point for local systems with 32 GiB RAM. Record compiler, SDK and Rust versions, commit SHA, complete build logs and any first failing command. Do not bypass sandboxing or disable tests to force a successful result.

## Acceptance gates

- P0a: fork baseline matches upstream; development branch isolated.
- P0b: native x64 Release build completes; preserve logs and compiler versions.
- P0c: launch browser with no WSL; navigate to local HTML and HTTPS; exercise JavaScript, tab creation, resizing, scrolling and clean shutdown. Check helper processes and crash logs.
- P0d: run upstream tests and record failures/skips separately; assess Windows sandbox configuration. Do not claim security or daily-use readiness based on a startup smoke test.
- P1: package the installed tree with runtime libraries, resources, helper executables and applicable licenses; verify on a clean Windows machine without the compiler toolchain.

Upstream [Windows tracking issue](https://github.com/LadybirdBrowser/ladybird/issues/38). Upstream CI uses Blacksmith runners; its release workflow excludes forks. A fork-specific GitHub-hosted Windows workflow is needed to validate CI independently.
