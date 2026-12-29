# Development

## Setup

```sh
git clone --recurse-submodules https://github.com/sachahjkl/feuille
cd feuille
nix develop        # Linux: the pinned Formula compiler, the prebuilt toolkit native library, the git hooks
```

On Linux without Nix: Formula (Trame's pinned compiler), clang, lld and fontconfig. `trame build_native` fetches the prebuilt
toolkit native library from `trame`'s matching release archive; install Rust/cargo only to build `native/trame`
locally with `TRAME_NATIVE_BUILD_LOCAL=1`.

## feuilletool

Every step is a command of `tools/feuilletool`. `./build.sh` is its shortcut for `build`.
On Linux, build the tool with:

```sh
mkdir -p build
formula build --emit obj --collection trame=ext/trame/src --collection vendor=ext/trame/vendor tools/feuilletool -o build/feuilletool.o
cc -no-pie build/feuilletool.o -lm -ldl -lpthread -o build/feuilletool && rm -f build/feuilletool.o
./build/feuilletool help
```

| Command | What it does |
|---|---|
| `build [release]` | the toolkit's native library (text, PDF) when its sources changed, then `build/feuille` (debug; `release`: optimised) |
| `test` | the headless tests of `src` and `src/thumbnail` |
| `check` | changelog, roadmap, scopes, translations, toolkit pin, host and tool checks, headless tests, release build; also checks Windows and Darwin from Linux |
| `changelog new <type> <text>`, `check`, `preview` | a fragment of `changelog.d/`, their check, what the next version brings |
| `logo` | `assets/logo*.png`, `assets/feuille.ico` and `.project/image.png`, drawn by the toolkit's paint package |
| `notices [--check]` | `THIRD-PARTY-NOTICES`: the licences of the toolkit, its fonts and icons, Formula's standard library, the native library's crates (hayro among them); run when bumping `trame` or `WORKS` |
| `site build\|check\|card` | the site; `check` also checks that each system's browser is offered its own download |
| `i18n fr [-check]` | `i18n/fr.txt` from the code's texts |

Set `TRAME=<folder>` to use another Trame checkout. The Nix package reads Trame directly from the store.
The tool writes native libraries and the Windows runtime to the application's `build/` directory.

The flake's package does not read the submodule: `nix run github:sachahjkl/feuille` fetches a tarball, which has no
submodule. It takes the toolkit from the input `trame` of `flake.nix`, pinned to a commit. A move of the
submodule moves the pin too: set the input's url to `github:sachahjkl/trame/<the submodule's commit>`, then
`nix flake lock`. `check` refuses a pin that is not the submodule's commit.

## Apple Silicon

Use macOS 13 or later, the Xcode Command Line Tools, a Formula compiler with Darwin arm64 object support, and
Rust with the `aarch64-apple-darwin` target. From the Feuille checkout, run:

```sh
mkdir -p build
formula build --target darwin --emit obj --collection trame=ext/trame/src --collection vendor=ext/trame/vendor tools/feuilletool -o build/feuilletool.o
clang -arch arm64 -mmacosx-version-min=13.0 build/feuilletool.o -framework AppKit -framework QuartzCore -lobjc -o build/feuilletool
./build/feuilletool build
./build/feuilletool test
./build/feuille --version
```

Trame builds the native archive locally in `build/native/darwin-arm64`. The version command prints `feuille x.y.z`
without opening a window. Use `./build/feuilletool build release` to prepare an executable for packaging.

CI opens a PDF at launch and a second PDF in the same debug bundle. It checks the path, page count and selection.
Trame then builds the release executable and tests installation from `build/macos/Feuille.dmg`. For local packaging, see
[Trame's packaging guide](../ext/trame/docs/macos-package.md). Use `build/feuille` and pass
`-documents:assets/documents.plist` to register Feuille as an alternate PDF editor in Finder.
The package uses an ad hoc signature for testing and has no notarization. This signature does not satisfy Gatekeeper
for public distribution.

Mount the disk image and drag Feuille to Applications. Use Finder's **Open With** menu to open a PDF in Feuille,
or drop the PDF into an open window. Replace the app from a new disk image to update it.
The in-app installer, setup commands, desktop integration switches, and in-place updates are unavailable.
Feuille does not install a Finder thumbnail provider.

## A change

- Comments and commit messages are in English. Comments say why.
- A change of design changes its intent file in `src/md` in the same commit.
- A change a person sees has its fragment in `changelog.d/`.
