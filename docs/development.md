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
| `build-darwin-platform-tests` | after building Feuille on macOS, link the pinned Trame platform tests for the isolated runner |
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
clang -arch arm64 -mmacosx-version-min=13.0 build/feuilletool.o -framework AppKit -framework CoreFoundation \
  -framework CoreGraphics -framework Network -framework QuartzCore -lobjc -o build/feuilletool
./build/feuilletool build
./build/feuilletool test
./build/feuille --version
```

Trame builds the native archive locally in `build/native/darwin-arm64`. The version command prints `feuille x.y.z`
without opening a window. Use `./build/feuilletool build release` to prepare an executable for packaging.

The Apple Silicon workflow runs the application and thumbnail suites offscreen. It requires exact passing counts for
Finder requests, drop offers, menu commands, printing and shutdown. It also runs the pinned Trame print and
shutdown tests. These cover rejected window generations, cancellation, render bands and native shutdown.

Trame opens two generated PDFs in the same signed debug bundle on the isolated `macos-26` runner. Feuille verifies
the exact path, page count, selected first-page picture and native menu before Trame captures the second PDF.
Trame then builds the optimized app, verifies its signature and version, and creates `Feuille.dmg` for development testing.
The installation test copies the app from a read-only mount to a private Applications directory and detaches the image.
It checks the installed signature and version, launches the app through LaunchServices, captures the actual window
with its title bar, and requires a normal quit. The workflow requires `Feuille.dmg`, `finder.png` and `window.png`.

The automated print tests do not open a printer sheet. Reorder two pages and rotate one.
Check the order and rotation in Feuille. Choose **File > Print**.
Check the page range, paper size, orientation and number of copies in the macOS sheet. The sheet has no page preview.
Cancel the sheet. Check that the edits remain.

For local packaging, see [Trame's packaging guide](../ext/trame/docs/macos-package.md). Use the release
`build/feuille` and pass `-documents:assets/documents.plist` to register Feuille as an alternate PDF editor.
Trame links the native archive and the required system frameworks, including ApplicationServices for PrintCore.
The bundle needs no bundled frameworks. See [macOS installation](desktop.md#macos) for the public DMG, checksum and first launch.

## A release

From a clean checkout, run `./build/feuilletool ship minor`. Use `patch`, `major` or an explicit version for a different increment.
The tool updates the version and changelog, runs the checks and creates a local commit and annotated tag.
Configure Git to sign annotated tags. Verify the signature with `git tag -v vX.Y.Z` before you push.

Push the commit to `master` first. Wait for CI and Apple Silicon to pass on that exact commit.
Then push only the verified tag with `git push origin refs/tags/vX.Y.Z`.
A manual run builds unsigned test packages and never publishes.

The [release workflow](../.github/workflows/release.yml) checks the signed tag and both push runs.
It takes the tested DMG from its own artifact. The signing step uses the repository's `UPDATE_SIGNING_KEY`.
The tool verifies the manifest against the product's public key and the disk image.
The workflow rejects a changed tag, an existing release or a draft for that version.

One GitHub release contains 14 files: three packages and their checksums, two standalone programs,
and three signed manifests with their detached signatures. The Mac updater installs the entire app bundle.

## A change

- Comments and commit messages are in English. Comments say why.
- A change of design changes its intent file in `src/md` in the same commit.
- A change a person sees has its fragment in `changelog.d/`.
