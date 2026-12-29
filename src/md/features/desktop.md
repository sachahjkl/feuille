# feuille on the desktop

## Purpose

feuille is installed, started and found as its siblings (classeur, papier) are: one install for the person, one window
per person, a second start that hands its file to the first. A person who installed one knows how to install the
others. The how-to is [docs/desktop.md](../../../docs/desktop.md).

## Decisions

- **The disk image on macOS 13 and later.** Finder registers Feuille as an alternate PDF editor from the app bundle.
  Users install and replace the bundle from the disk image. Feuille does not offer in-place installation or updates
  on macOS. The About dialog links to the releases.
- **One build path for all three systems.** Feuille declares its target systems and headless test packages to Trame.
  The Linux check also checks the Darwin source with its target defines. Trame keeps the Apple Silicon archive apart
  from the Linux archive because both share a file name but use different object formats. The packaging job can read
  the version from the executable without opening a window. An ad hoc signature serves the install test.
- **The toolkit's install on Windows and Linux.** `trame:setup` through `prefs_page.Install`: `feuille --install`, `--uninstall`,
  `--status`, `--setup`, the dialog and the settings' Installation page. feuille gives its identity (`src/integration.fm`:
  its name, its icons, "PDF Reader", `Office;Viewer;Graphics;`) and its boxes. Windows offers the install at the start
  (`SETUP_AT_START`, `src/system_windows.fm`); Linux has Nix or `feuille --install`.
- **Three boxes: the PATH, Open with, the default.** "Open PDF files with Feuille" puts Feuille in the file managers'
  Open with (the toolkit's `Documents` part: `.pdf`, `application/pdf`); "Feuille opens PDF files by default" makes it
  the PDF files' application on Linux, and opens Windows' Default apps page at Feuille, since Windows lets only the
  person choose. The PDF type is always named, box ticked or not: an uninstall reads it to take it away.
- **The menu and the session follow the installed copy only**, by the toolkit (`prefs_page.install_follow`):
  `general.menu` and `general.autostart` stay hidden until the install's reading finds that the copy that runs is the
  installed one; then a change of either applies to that install, its other parts left as the install made them. A
  build or Nix's copy installs nothing because of a preference. feuille has no code of its own for them.
- **One window per person on Windows and Linux** (`trame:instance`, `instance.Launch` and `host.instance_serve` on a
  thread of its own). A
  second `feuille file.pdf` sends its file, its launcher's activation token and `--setup` when given; the first opens
  the file as a drop does (an edited document asks first), raises its window with the token (Wayland's focus rule) and
  ends nothing. `--status` pings it; an installer's quit asks as Quit does. A debug build has its own name: a build
  tried beside the installed copy does not hand its files to it.
- **New window** starts another feuille with no file. It owns no instance (the first one has it), so it is a window of
  its own; a later start still goes to the first.
- **Finder uses document requests.** Trame delivers the same requests at launch and while the window runs, separately
  from drag and drop. A launch request takes priority over reopening the last PDF. Feuille owns the queued paths
  by taking one batch from the host at a time. The callback queues the batch without walking or copying its paths.
  If the window is minimized, restore it so the open or its confirmation is visible.
- **The macOS command line uses Trame.** Trame removes one leading LaunchServices process serial number before Feuille
  reads any options. After `--`, Feuille reads the argument as a path, even if it matches an installation flag.
- **The Finder test checks the loaded document.** The cold and warm opens use generated PDFs with different page
  counts and names with accents and spaces. One debug snapshot must show the exact path, page count, and first-page
  selection after loading ends. A request can arrive while the old document is still visible. Trame owns the
  application lifecycle on the isolated macOS runner.
- **Each open gets its turn.** One queue holds Finder batches, completed drops, picker selections and paths from
  second instances. Finder keeps every path in input order, including names with no extension. The queue retains the
  current path's storage through discard confirmation. An open waits for the current
  load or password prompt, a dialog, or an outstanding edit. Feuille tracks its file dialogs
  until the answer because the system picker runs outside the toolkit's view. The window checks for unsaved
  changes before it sends the path to the document worker. Cancelling a file dialog leaves the queue in place.
  Cancelling a discard keeps the current document and cancels that open.
  The system's close request goes through the same discard confirmation as Quit.
- **The end's order.** The instance is let go (`host.instance_serve_stop`) before the window closes its state, then the
  install's thread ends, then the installed copy (an install's Launch) starts, then `host.program_end` ends the crash
  session and starts the new program when `host.restart_after_exit` asked for it (an update, Restart): each one that
  starts finds the name free and the session closed.

## Subtleties

- The executable's path is read once at the start (`host.Program_Start.executable`): after an update the file is the new
  program, and a restart or new window reads nothing on the interface's thread.
- Everything that waits on the system is a task (`src/launch.fm`): the browser, the file manager, Open with and its
  list of applications, the desktop's recent files, a new feuille. Headless (the tests), nothing starts: what would have
  is noted in `app.opened`.
- The tests never reach the instance: `run` owns it, and the tests call `app_open` headless.
