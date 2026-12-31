# Feuille on the desktop

## Windows

Unzip the archive and start `feuille.exe`: its Setup offers to install it for you. Install copies it to
`%LOCALAPPDATA%\Programs\feuille` and writes a launcher in the Start menu, `feuille` on your PATH and the Settings >
Apps entry. The same dialog repairs, upgrades (start the newer `feuille.exe`) or removes the install: `feuille --setup`,
Settings > Apps > Feuille > Uninstall, or Feuille's own settings, page Installation, which also says where everything
is. Keep standalone runs the copy where it is, and the Setup does not ask again.

With the PATH comes `feuille.com` beside `feuille.exe`: in cmd or PowerShell `feuille` runs `feuille.com`, which gives
the install's commands their output and their exit code, and gives the prompt back at once for `feuille file.pdf`.

## Linux

`feuille --install` installs the downloaded program for you: the program in `~/.local/share/feuille`, and

- a launcher in the applications menu, with its icons;
- a link `~/.local/bin/feuille`, so that `feuille` works in a terminal.

```sh
tar -xzf feuille-0.3.0-linux-x64.tar.gz
./feuille-0.3.0-linux-x64/feuille --install      # or --setup: the dialog, which says what is there
feuille --status                                 # what is there, and whether feuille runs
feuille --uninstall                              # takes it all away; the settings stay
```

Feuille needs Vulkan (any driver, Mesa included), fontconfig and libxkbcommon.

## macOS

**Mac (Apple Silicon, macOS 13 or later):** Download the DMG and its `.sha256` file from the [latest release](https://github.com/sachahjkl/feuille/releases/latest).
In Terminal, run `shasum -a 256` followed by the DMG path. Compare the result with the hash in the `.sha256` file.
If the checksum matches, open the DMG and drag Feuille to Applications.
The app has an ad hoc signature. Apple has not notarized it. macOS can block the first launch.
Use **Open With > Feuille** in Finder, or drop a PDF into an open window.

In **Settings > Updates**, check for a release and install it. Select **Restart now** when the update is ready.
If Feuille asks about unsaved edits, cancel and save a copy to keep them.
Feuille has no in-app installer, desktop integration switches or Finder thumbnail provider on macOS.

## The settings of a Windows or Linux install

Once the copy that runs is the installed one, the settings' General page shows two switches: In the applications menu
(`general.menu`) and Start with the session (`general.autostart`). They act on that install only: a copy that is not
installed (a build, Nix's) installs nothing because of a setting. The installed copy updates by itself
(`update.auto`).

## File associations on Windows and Linux

The install's dialog has two boxes for it:

- "Open PDF files with Feuille": the file managers list Feuille under Open with (on by default).
- "Feuille opens PDF files by default": on Linux Feuille becomes the PDF files' application; on Windows the system's
  Default apps page opens at Feuille, where you choose it (Windows lets only you set a default).

Nix's package declares the PDF type itself.

## Thumbnails of PDFs

The box "PDF thumbnails in the file managers" (on by default) shows each PDF as its first page, its form layer hidden:

- Windows: Explorer loads Feuille's own thumbnail provider, `feuille_thumbnails.dll`, which the install writes beside
  `feuille.exe` (the program carries it inside: nothing else is downloaded) and registers for you alone. Explorer may
  keep the old icons in its cache until it is restarted.
- Linux: the install writes `~/.local/share/thumbnailers/feuille.thumbnailer`; the file managers run
  `feuille --thumbnail <file> <picture> <size>`.

A protected PDF shows no thumbnail: there is no password to give there.

## Open in the current window

On Windows and Linux, `feuille file.pdf` sends the file to the first window and brings it to the front.
On macOS, Finder sends the open request to the running app. Feuille asks before replacing a document with unsaved edits.

## NixOS and home-manager

The flake builds Feuille from source:

```nix
# flake.nix of your system
inputs.feuille.url = "github:sachahjkl/feuille";

# configuration.nix, or home.nix with home.packages
environment.systemPackages = [ inputs.feuille.packages.x86_64-linux.default ];
```
