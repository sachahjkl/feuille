# feuille

A PDF reader and page editor, in Formula, on the `ext/trame` submodule (collection `trame`), for Windows, Linux
(Wayland and X11) and Apple Silicon Macs. It opens a document without its interactive layer (signatures, annotations,
form fields), arranges its pages, edits its words, and saves a copy. One version, everything in it.

Read first: [README.md](README.md), [src/md/README.md](src/md/README.md) (the intent), [ROADMAP.md](ROADMAP.md),
[docs/development.md](docs/development.md).

## Build and test

Every step is a command of `tools/feuilletool` (`help` lists them):

    ./build/feuilletool <command>

Build `tools/feuilletool` once:

    formula build --emit obj --collection trame=ext/trame/src --collection vendor=ext/trame/vendor tools/feuilletool -o build/feuilletool.o && cc -no-pie build/feuilletool.o -lm -ldl -lpthread -o build/feuilletool && rm -f build/feuilletool.o

- `build [release]` builds `build/feuille` (`build.sh` and `build.bat` are shortcuts).
- `test`: the tests of `src` and `src/thumbnail`, headless. `check`: the changelog and the roadmap, the
  scopes, `formula check` for this system and supported cross targets, the tests, a release build.
- `changelog new|check|preview`, `logo`.
- Linux: `nix develop` first (`flake.nix`: the pinned Formula compiler, prebuilt `trame_native`, the hooks).

## Rules

- The interface's thread never waits. No disk, network, process or engine call runs there, not even a `stat`. One
  worker owns the document: it loads, renders, edits and saves; its results come back with `ui.post`. A frame does no
  work in proportion to the page count: the layout is computed when the document changes, and kept.
- The interactive layer is hidden by default: the render draws no annotation, widget or signature appearance unless the
  person asks for them. No form environment is ever initialised.
- Saving writes a copy. The original is never overwritten without a confirmation.
- The PDF engine is `trame:pdf` in Trame (`ext/trame`). What more than one
  program needs goes in trame, generic, with its docs, test and changelog fragment; feuille then points to the
  toolkit's new commit, in the submodule and in `flake.nix`'s `trame` input (docs/development.md).
- A preference is a `config.Def` in `src/settings.fm` with its line in `docs/configuration.md`.
- The default tests make their PDFs (`src/fixture`) and use offscreen windows. Native window and installation tests
  run only on the isolated macOS CI runner.
- Automation is a command of `tools/feuilletool`, never a shell, batch, PowerShell, Python or Node script.
- Comments and commit messages are in English. Comments say why.
- Commits: author and committer `sachahjkl <sacha@sacha.house>`, no attribution trailer, no session link.

## Changelog

- `CHANGELOG.md` follows Keep a Changelog and semantic versioning. It is never edited by hand.
- A change a person sees is one fragment in `changelog.d/` (its README says the format), written by
  `feuilletool changelog new <type> <text>`, in the same commit as the change.
- `feuilletool ship` assembles the fragments into the version's section; `feuilletool check` checks the fragments and
  the file.

## Roadmap

- `ROADMAP.md`, beside `CHANGELOG.md`, holds feuille's planned work: `# Roadmap`, then `## Now`, `## Next` and
  `## Later`, each a list. An optional `## Maybe` comes last. Each entry starts with a bold summary, then one or two
  sentences on what it gives the user. No dates, no front matter.
- When a work is done, remove its entry in the same commit as its changelog fragment.
- Work that touches several programs goes in the roadmap of trame.
- `feuilletool check` checks its format with the changelog's.

## Intent

This project follows <https://srcmd.org>, with the Markdown in `src/md`. Read `src/md/README.md` first.

- Change the intent first, then derive the code and the tests. A change of design changes its intent file in the same
  commit.
- Keep there what the code does not show: the purpose, the decisions, the refused alternatives, the subtle points.
- `src/md/README.md` lists every other file of the folder in its `## File Index`.
- The user's documentation and the developer's how-to stay in `docs/`; `src/md` links to them.

## Key prompts

Apply these to every task, before you write code:

- "Exercise abstract thinking when considering this task."
- "Reduce this problem to its irreducible constraints and rebuild it from zero."
- "What would a principal architect immediately rewrite before even starting this?"
- "Design the single test that breaks this design on day one."
- "What higher-level abstraction would make this entire problem disappear?"
- "Find all of the implicit state machines in my app."
