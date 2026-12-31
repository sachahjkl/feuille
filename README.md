<p align="center"><img src="assets/logo_128.png" width="96" alt="feuille logo"></p>

<h1 align="center">feuille</h1>

<p align="center"><b>PDF viewer and editor</b></p>

<p align="center">
<a href="https://github.com/sachahjkl/feuille/actions/workflows/ci.yml"><img src="https://github.com/sachahjkl/feuille/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
<a href="https://feuille.froment.software/"><img src="https://img.shields.io/badge/site-feuille.froment.software-f59a3c" alt="site"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/licence-MIT-555" alt="MIT"></a>
</p>

feuille opens a PDF without the signatures, annotations and form fields that block other readers: only the pages' own
content is drawn, and nothing on the page takes the keyboard or asks for input. Ctrl+L draws the form layer when you
want it. A protected PDF asks for its password in the window.

<p align="center"><img src="docs/screenshots/main.png" alt="An application form as feuille opens it: its fields and its signature box hidden"></p>

| The form layer, on demand (Ctrl+L) | Every command at Ctrl+K |
|---|---|
| ![The same form with its fields drawn](docs/screenshots/layer.png) | ![The command palette](docs/screenshots/palette.png) |
| **Written and drawn on a page** | **The password, in the window** |
| ![A name written in the form's empty field, the title circled in red, a line highlighted](docs/screenshots/text.png) | ![A protected PDF asks its password](docs/screenshots/locked.png) |
| **A signature, typed in a hand you choose (S)** | **Or drawn, with a fountain pen's ink** |
| ![The signature's dialog: the name in five hands, its slant, its flourish, the place and the date](docs/screenshots/signature.png) | ![A signature drawn on the pad with a fountain pen, thick and thin](docs/screenshots/signature-drawn.png) |
| **Signed where you click** | **The settings (Ctrl+,)** |
| ![The form signed at its foot, the signature following the pointer](docs/screenshots/signed.png) | ![The settings](docs/screenshots/settings.png) |
| **Light** | |
| ![The light theme](docs/screenshots/light.png) | |

One small native program, written in [Formula](https://github.com/sachahjkl/formula) on
[Trame](https://github.com/sachahjkl/trame), its PDF engine built in
([hayro](https://github.com/LaurenzV/hayro), through the toolkit's `trame:pdf`). Available for Windows, Linux and
Apple Silicon Macs. Its site:
[feuille.froment.software](https://feuille.froment.software/).

## Features

- **Nothing blocks the page**: the signatures, annotations and form fields stay hidden unless you ask (Ctrl+L).
- **Arrange the pages**: turn, add, remove, reorder them (drag their thumbnails), add the pages of another PDF, take one
  out as its own PDF. Every edit undoes and redoes; a copy is saved, the original replaced only after a question.
- **Write and draw on a page**: text (T) in a font, size and colour you choose, on a background that can hide what is
  under it; rectangles, ellipses to circle a word, lines, arrows, the pen, the highlighter. Drag a mark to move it.
- **Sign** (S): your name in one of five script hands, slanted, with a flourish; or drawn on a pad with a ballpoint, a
  fountain pen, a felt pen or a brush, whose ink thins when you go fast. "Read and approved", the place and the date
  if you want them. Click on each page that asks for it. Keep as many signatures as you need (yours, your initials),
  and export them to a file to import them on another computer.
- **Fast**: only the pages near the view are drawn, on a thread of their own. A long document scrolls as a short one,
  and the window never waits.
- **It remembers**: each PDF opens again at its page and its zoom; the last one comes back at the start; the recent
  ones are a key away (Ctrl+Shift+O).
- **Command palette** (Ctrl+K): every command and setting found by typing; `@` a page, `/` a recent PDF.
- **Context menus**: a right click on a page or a thumbnail for its edits, its path, its folder, Open with.
- **Open in the current window**: use Finder on macOS, or `feuille file.pdf` on Windows and Linux.
- **Print edited pages**: use the command palette or **File > Print** on macOS.
- **Settings** (Ctrl+,): a page per subject, searched, the themes as cards.

One version, everything in it; a licence only says you support it. What comes next is in [ROADMAP.md](ROADMAP.md).

## Keys

On macOS, use Command for the Ctrl shortcuts listed here.

| Key | |
|---|---|
| Ctrl+O, Ctrl+Shift+O | open a PDF; a recent one |
| Ctrl+S, Ctrl+E | save a copy; save the page alone |
| Page Up or ←, Page Down or →, Ctrl+Home, Ctrl+End, Ctrl+G | the previous, next, first, last page; a page by its number |
| Ctrl+wheel | zoom the pages |
| Ctrl+R, Ctrl+Shift+R | turn the page right, left |
| Alt+Up, Alt+Down | move the page |
| Delete, Ctrl+Shift+N, Ctrl+I | remove the page; add a blank one; add the pages of a PDF |
| Ctrl+Z, Ctrl+Shift+Z | undo, redo |
| T, R, E, L, A, P, H | text, rectangle, ellipse, line, arrow, pen, highlighter |
| S | sign: the signature's dialog, then a click on each page |
| Ctrl+L, Ctrl+B | the form layer; the thumbnails |
| Ctrl+Shift+C | copy the path |
| Ctrl+N, F11 | a new window; full screen |
| Ctrl+K, F1 | the command palette; every key |
| Ctrl+, | settings |

## Install

- Windows 10 and 11, Linux: unpack the [stable release](https://github.com/sachahjkl/feuille/releases/latest).
  Start Feuille from the unpacked folder or run `feuille --install`.
- **Mac (Apple Silicon, macOS 13 or later):** Download the DMG and its `.sha256` file from the [latest release](https://github.com/sachahjkl/feuille/releases/latest).
  In Terminal, run `shasum -a 256` followed by the DMG path. Compare the result with the hash in the `.sha256` file.
  If the checksum matches, open the DMG and drag Feuille to Applications. Use **Settings > Updates** for later releases.
  The app has an ad hoc signature. Apple has not notarized it. macOS can block the first launch.
  See [Finder integration](docs/desktop.md#macos).
- Nix: `nix run github:sachahjkl/feuille -- file.pdf`, or `nix profile add github:sachahjkl/feuille`.

## Documentation

- [Usage](docs/usage.md): reading, arranging, writing and drawing on a page.
- [Configuration](docs/configuration.md): every preference.
- [The desktop](docs/desktop.md): the install, the menu, one window.
- [Architecture](docs/architecture.md): the files, the threads and the tests.
- [Intent](src/md/README.md): why the code has its shape, the decisions and the refused alternatives.
- [Development](docs/development.md): building, testing, `feuilletool`.

## Build

```sh
git clone --recurse-submodules https://github.com/sachahjkl/feuille && cd feuille
nix develop
./build.sh release      # build/feuille
```

For Apple Silicon build instructions, see [Development](docs/development.md#apple-silicon).

## Licence

MIT, see [LICENSE](LICENSE). hayro is under the MIT or Apache-2.0 licence; the Lucide icons under the ISC licence.
THIRD-PARTY-NOTICES lists every work the program holds.
