# TypeTreeRipper

Fork from [TypeTreeRipper](https://github.com/DaZombieKiller/TypeTreeRipper)

## Requirements

- Windows x64
- CMake 3.29 or newer and Ninja
- LLVM with `clang-cl` and `lld-link` on `PATH`
- Microsoft C++ headers, libraries, and Windows SDK

Initialize the two shallow third-party submodules after cloning:

```sh
git submodule update --init --depth 1 thirdparty/detours thirdparty/wil
```

## Building

Configure and build with the LLVM `clang-cl` preset:

```sh
cmake --preset clang-release
cmake --build --preset clang-release
```

The build tree is generated in `build/`.

## Usage (Windows)

The TypeTreeRipper module functions as a proxy for `version.dll` or `winhttp.dll`, but can also be injected at process start.

When loaded, the module waits for the engine to initialize and then initiates a type tree dump. The data will be written to `release.ttbin` (when dumping from the editor, an `editor.ttbin` will also be produced) and then the process will terminate.

The included `TypeTreeRipper.Converter` tool can be used to convert `.ttbin` files to `.tpk` or the legacy struct dump format.
