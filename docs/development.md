# Development

## Setup

```sh
git clone --recurse-submodules https://github.com/sachahjkl/feuille
cd feuille
nix develop        # the pinned Odin, the prebuilt toolkit native library (GT_NATIVE_PREBUILT), the git hooks
```

Without Nix: Odin `dev-2026-11a` (`odin.version`), clang and lld, fontconfig (`tk build_native` fetches the prebuilt
toolkit native library from `gui_toolkit`'s matching release archive; install Rust/cargo only to build `native/gt`
locally with `GT_NATIVE_BUILD_LOCAL=1`).

## feuilletool

Every step is a command of `tools/feuilletool`. `./build.sh` is its shortcut for `build`.

```sh
odin run tools/feuilletool -collection:gt=ext/gui_toolkit/src -out:build/feuilletool -keep-executable -- help
```

| Command | What it does |
|---|---|
| `build [release]` | the toolkit's native library (text, PDF) when its sources changed, then `build/feuille` (debug; `release`: optimised) |
| `test [names]` | the tests of `src` and the tool, with no window of the system |
| `check` | the changelog and the roadmap, the scopes, `odin check -vet` for this system, Windows and macOS and of the tool, the tests, a release build |
| `changelog new <type> <text>`, `check`, `preview` | a fragment of `changelog.d/`, their check, what the next version brings |
| `logo` | `assets/logo*.png`, `assets/feuille.ico` and `.project/image.png`, drawn by the toolkit's paint package |
| `notices [--check]` | `THIRD-PARTY-NOTICES`: the licences of the toolkit, its fonts and icons, Odin's core library, the native library's crates (hayro among them); run when bumping `gui_toolkit` or `WORKS` |
| `site build\|check\|card` | the site; `check` also checks that each system's browser is offered its own download |
| `i18n fr [-check]` | `i18n/fr.txt` from the code's texts |

`build`, `test` and `check` are gui_toolkit's (`toolbox.build_commands`). `GT=<folder>` builds against another checkout
of gui_toolkit.

The flake's package does not read the submodule: `nix run github:sachahjkl/feuille` fetches a tarball, which has no
submodule. It takes the toolkit from the input `gui_toolkit` of `flake.nix`, pinned to a commit. A move of the
submodule moves the pin too: set the input's url to `github:sachahjkl/gui_toolkit/<the submodule's commit>`, then
`nix flake lock`. `check` refuses a pin that is not the submodule's commit.

## A change

- Comments and commit messages are in English. Comments say why.
- A change of design changes its intent file in `src/md` in the same commit.
- A change a person sees has its fragment in `changelog.d/`.
