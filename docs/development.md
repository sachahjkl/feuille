# Development

## Setup

```sh
git clone --recurse-submodules https://github.com/sachahjkl/feuille
cd feuille
nix develop        # the pinned Formula compiler, the prebuilt toolkit native library (TRAME_NATIVE_PREBUILT), the git hooks
```

Without Nix: Formula (`trame`'s pinned compiler), clang and lld, fontconfig (`trame build_native` fetches the prebuilt
toolkit native library from `trame`'s matching release archive; install Rust/cargo only to build `native/trame`
locally with `TRAME_NATIVE_BUILD_LOCAL=1`).

## feuilletool

Every step is a command of `tools/feuilletool`. `./build.sh` is its shortcut for `build`.

```sh
formula build --emit obj --collection trame=ext/trame/src --collection vendor=ext/trame/vendor tools/feuilletool -o build/feuilletool.o
cc -no-pie build/feuilletool.o -lm -ldl -lpthread -o build/feuilletool && rm -f build/feuilletool.o
./build/feuilletool help
```

| Command | What it does |
|---|---|
| `build [release]` | the toolkit's native library (text, PDF) when its sources changed, then `build/feuille` (debug; `release`: optimised) |
| `test [names]` | the tests of `src` and `src/thumbnail`, with no window of the system |
| `check` | the changelog and the roadmap, the scopes, `formula check` for this system and Windows and of the tool, the tests, a release build |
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

## A change

- Comments and commit messages are in English. Comments say why.
- A change of design changes its intent file in `src/md` in the same commit.
- A change a person sees has its fragment in `changelog.d/`.
