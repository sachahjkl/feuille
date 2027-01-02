# Changelog

All notable changes to feuille are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the versions follow [semantic versioning](https://semver.org/).

## [0.24.4] - 2027-01-02 12:43

### Changed
- **Manage your licence in Settings.** Select the trial status to open Licence. You can replace your licence or confirm its removal. If verification fails, your current licence stays active.

## [0.24.3] - 2027-01-01 13:08

### Added
- **Seven-day trial.** The Licence page shows the time left. All features remain available after the trial expires.

### Changed
- **Mac installation.** Finder shows Feuille beside the Applications folder. The background shows where to drag the app.

### Fixed
- **Single-line fields.** Text stays visible as you type. On Windows, the caret and selection stay aligned with the text while fonts load.

## [0.24.2] - 2027-01-01 04:32

### Fixed
- **Keep the last settings edit**: Leaving Settings applies the field you are editing and cancels any remaining import rows.
- **Save preferences while idle**: Retry pending preference writes and report write failures without waiting for input.
- **Local date for signatures**: Feuille uses the local calendar date as soon as the signature dialog opens.
- **Restart after saving preferences**: Feuille closes without relaunching if it cannot save the latest preferences.
Feuille loads the profile and signature library on a worker before opening the window.
- **Detached view close**: Closing a detached view keeps the main window responsive and saves the view's picker settings.
Feuille retries saving even while the main window is hidden.
- **Close after the last window**: Finish pending saves and release background work even after the last window closes.
When you quit, the app takes all windows and native dialogs off the screen before it waits for background work.
The shutdown time limit also covers native window destruction.
If both shutdown workers are temporarily unavailable, each gets a retry within the same time limit.

## [0.24.1] - 2026-12-31 18:26

### Added
- **Signed updates for Apple Silicon**: Each stable release now includes a signed update manifest for the tested Mac disk image alongside the Linux and Windows updates.
- **Signed updates on macOS**: Install updates from Settings. Feuille asks before restarting with unsaved PDF edits.
- **Download Feuille for Mac.** The site offers a DMG and its SHA-256 checksum for Apple Silicon on macOS 13 or later.
Apple has not notarized the app. macOS can block the first launch.

### Changed
- **Choose a download on the home page.** On a desktop, the button downloads the file for your system.
Use the arrow to choose another file. On mobile, the button opens the full list.

## [0.24.0] - 2026-12-31 04:48

### Added
- **Print on macOS**: Choose File > Print to print the current page order, rotations and marks. Cancelling leaves your edits in place.
- **macOS title bar and menus**: Use the native window controls on the left and access PDF actions from the menu bar. Page navigation and zoom stay in the document toolbar.
- **Feuille on Mac**: Development builds run on Apple Silicon with macOS 13 or later.
Open PDFs from Finder or drop them into Feuille.
Feuille keeps requests in order while a dialog is open and asks before discarding unsaved edits.

### Changed
- **Clearer PDF controls and messages**: Shorter tool labels, clearer save and import messages, and less repeated text in the empty view and settings.
- **Document display on Apple Silicon.** Metal now draws the page and its controls directly as you scroll through a PDF.
- **Rysana Mono is the default monospace font.** If you selected another font, the application keeps your choice.

### Fixed
- **Native menu order on macOS**: Menu commands now run between the input events that preceded and followed them in their window.
- **Stable About buttons**: Keep the buttons in place when the logo loads so a click on What's new still opens the release notes.
- **Hide unsupported settings on macOS.** Settings and the command palette no longer offer application menu shortcuts or automatic startup at login.
- **Keep annotations when the PDF changes.** If the file changes on disk, Feuille reloads it when you have no edits. If you have unsaved annotations, Feuille keeps them and warns you.
- **PDF drops**: Feuille opens the first PDF from the dropped files even when another drag enters the window immediately after the drop.
- **Large file selections**: Finder requests and file drops no longer stall the window while Feuille prepares to open them.
- **macOS launch arguments**: Feuille starts when LaunchServices adds a process serial number before its arguments.
Use `--` to open a PDF whose name looks like an option.

## [0.23.0] - 2026-12-18 14:40

### Changed
- **Navigate from the page counter.** Jump to a page, follow numbered thumbnails and change annotation styles without moving the page. Document settings preview the current page with the form layer as it will appear on opening.

### Fixed
- **Defer native title updates.** Opening or editing a PDF now updates the window title after the interface build, avoiding a possible stall during that build.

## [0.22.5] - 2026-12-17 21:38

### Fixed
- **Windows builds.** The project tool now links the thread wait and wake functions that Formula 0.23.0 uses.
- **Responsive document and signature controls**: Opening, editing and rendering a PDF, or keeping a signature, no longer waits for a worker lock.

## [0.22.4] - 2026-12-16 23:13

### Changed
- **Formula diagnostics.** Builds now report all Formula diagnostics as errors in the project’s sources and tools.

### Fixed
- **Window controls stay aligned on Wayland.** Switching between tiled and floating windows now keeps the drawing at the correct size.
- **Build with current Formula syntax.** The application and its build tool now use Trame 0.427.2.

## [0.22.3] - 2026-12-13 19:21

### Fixed
- **Installer icon.** The installation dialog now shows the program icon instead of an initial.

## [0.22.2] - 2026-12-12 23:13

### Changed
- **Read-only Trame builds.** Nix reads Trame directly from the store. Windows archives include the Agility SDK licence.

## [0.22.1] - 2026-12-07 06:14

### Changed
- **Formula 0.8.0 and Trame 0.383.0**: builds now use Formula 0.8.0 and Trame 0.383.0. About dialogs and diagnostics show Trame, Windows crash reports gain PE symbol fallback, and Wayland cursor timing and scaling are fixed.

## [0.22.0] - 2026-12-02 23:27

### Changed
- **Compact settings with hover tooltips and smaller Linux binaries (`gui_toolkit` v0.375.0).** Settings show each option's description in a delayed hover tooltip on its name instead of an inline paragraph. Linux renders directly with Vulkan and strips unused code with `-Wl,--gc-sections`. Windows renders with Direct3D 12 with runtime Vulkan fallback, and builds reuse the toolkit's prebuilt `gt_native` library.

## [0.21.0] - 2026-12-01 13:13

### Changed
- **The leaf logo is in the title bar, and the file dialog opens network folders.** The title bar shows Feuille's own logo; the file dialog opens an smb:// or sftp:// address typed in its path bar; the caret glides to its new place (Appearance › Caret); the page zoom goes from ×0.25 to ×8.

## [0.20.0] - 2026-12-01 12:51

### Added
- **Binary cache for `nix run`**: `nix run github:sachahjkl/feuille` downloads the built program from https://cache.froment.software instead of building it.

### Changed
- **A new fixed-width font, chosen in the settings.** Paper Mono is the default; Appearance › Text chooses another and its OpenType features. Drawing a frame takes less work from the graphics card.

## [0.19.2] - 2026-11-28 16:01

### Changed
- **Shorter program description and cleaner About dialog.** The desktop entry and package metadata now read "PDF viewer and editor", and the About dialog omits the subtitle under the program name.

## [0.19.1] - 2026-11-28 13:50

### Changed
- **Command palette Recent items are no longer repeated below.** Tabs are tighter, and stacked view tabs show a close cross on the active tab and close on middle click.

## [0.19.0] - 2026-11-28 11:19

### Changed
- **About Feuille opens a dialog with version, licence, diagnostics and What's new.** Shift+F1 (or the command palette) now opens an About dialog with the leaf logo, Feuille and toolkit versions, MIT licence, a built-in What's new button, links to the site, release notes and issue tracker, Copy version and Copy diagnostics.

## [0.18.0] - 2026-11-28 00:25

### Changed
- **The signature dialog uses Segmented tabs.** "Type it" and "Draw it" sit in a segmented switcher directly on the dialog's surface with no separate page frame. The debug window (Ctrl+Alt+Shift+D) is available in every build, and the first frame renders on the CPU while the graphics device starts.
- **Compact rows shortcut.** Compact rows now uses Ctrl+Shift+Alt+R instead of Ctrl+Alt+Shift+D, leaving Ctrl+Alt+Shift+D for the debug window.

## [0.17.1] - 2026-11-27 20:45

### Changed
- **The signature's tabs hold their page.** What "Type it" or "Draw it" shows sits on a page joined to its tab, framed apart from the colour, the words and the preview, which serve both.

## [0.17.0] - 2026-11-27 18:52

### Changed
- **Tabs look like tabs.** The signature dialog's "Type it" and "Draw it" are tabs with their icons, the chosen one rising out of the line under them, as everywhere in the program; the find highlight is a light fill with an edge, the text keeping its colour.

## [0.16.1] - 2026-11-27 17:10

### Fixed
- **The page keys go one page at a time, and the arrows turn pages.** ← and → go to the previous and the next page, as Page Up and Page Down do. Quick presses during a scroll add up instead of being lost, a short page is no longer skipped, and Page Up in the middle of a page goes to its top first.

## [0.16.0] - 2026-11-27 14:40

### Changed
- **Feuille starts faster.** The graphics device and its first shaders are made while the window opens.

### Fixed
- **A save is whole or nothing.** Saving a PDF, a page extracted or the signatures writes a new file and puts it in place at once: a save cut halfway (a full disk, a crash) leaves the file as it was, and a file saved over keeps its permissions and its links. feuille's own save no longer counts as a change made by another program.

## [0.15.1] - 2026-11-27 12:58

### Security
- **A program that feuille starts is found only in the folders of the PATH.** It is never taken from the current folder; on Windows, a batch file's arguments are quoted so that they cannot run other commands, and no console window opens.

## [0.15.0] - 2026-11-27 11:12

### Changed
- **The signature dialog can be resized, and its preview zoomed.** Make the dialog taller and the preview grows with it; the wheel, a double click, + and - zoom into the signature, a drag moves it, and a finer picture comes for a close zoom. A taller preview shows its zoom and the buttons −, +, 1:1 and Fit.

## [0.14.1] - 2026-11-27 10:48

### Changed
- **Dropdowns are tighter.** Their sides have less padding, an open list is never narrower than its rows, and the tooltip of a cut word fits on one line.

## [0.14.0] - 2026-11-27 08:05

### Added
- **A debug panel shows the document's state.** Ctrl+Alt+Shift+D opens the debug window; its Feuille tab shows the document as last read (pages, revision, edits, file stamp), the picture caches and the view's switches, and can open the document again or drop the pictures.

### Fixed
- **A turning wheel keeps scrolling the view.** A field that slides under the pointer during a scroll no longer takes the wheel; it does after the wheel rests.

## [0.13.0] - 2026-11-26 20:29

### Added
- **Feuille can be installed for every account of the computer.** The install dialog and the Installation page offer "Only me" or "Everyone on this computer" (Windows: Program Files, after one administrator prompt; Linux: /opt, through pkexec). A move between the two keeps the shortcut and the start with the session. An install for everyone is updated by an administrator: the Updates page says so.

## [0.12.2] - 2026-11-26 16:18

### Fixed
- **The program is about 860 KB smaller.** The release carried the whole icon font instead of the icons it uses.

## [0.12.1] - 2026-11-26 10:39

### Security
- **Run as administrator or root, feuille starts nothing a user can write.** It opens no web page, no "Open with" application, no terminal and no update, and installs nothing; a message says why.

## [0.12.0] - 2026-11-26 09:09

### Added
- **A PDF written by another program opens again by itself.** When the file shown changes on the disk (a LaTeX build, a printer driver, a sync client), feuille opens the new version. If it holds edits, the status bar says so and the edits stay on the version opened before.

### Changed
- **"Open with" shows the applications' icons.** The page menu and the "Open with another application…" menu show each application with its own icon, the default first.

## [0.11.0] - 2026-11-26 06:17

### Changed
- **The file dialog follows its folder and its preview can be closed.** The list updates when files change in the folder, the mouse side buttons go back and forward, the preview closes with Alt+P and stays closed, thumbnails come at the size of their card, and names sort in reading order (file2 before file10).

### Fixed
- **Rectangle selection works in scrolled views.** A selection drawn after scrolling now covers what the mouse went over.

## [0.10.1] - 2026-11-22 09:59

### Fixed
- **Opening the file dialog on Windows no longer crashes (`0xC0000374` heap corruption).** Listing a folder that holds NTFS junctions, symbolic links or OneDrive cloud reparse points (such as a user's home or Documents folder) double-freed the entry's path string because Odin's `os.stat` aliases its input path inside `File_Info.fullpath` on reparse points; link targets and thumbnail sizes are now resolved directly from Windows without `os.stat`.

## [0.10.0] - 2026-11-22 07:52

### Added
- **X11 stylus pressure and tilt, system shell actions, and wheel stepping.** A stylus's pressure and tilt now shape drawn signatures on X11 (XInput 2) as on Windows and Wayland; right-clicking a page or a file in the file browser shows the system's shell actions with their icons; closed dropdowns, segmented controls and numeric settings step with the mouse wheel; and opening a file or folder on Linux uses `xdg-open`.

### Changed
- **Signature date drums and compact language selector.** The signature dialog's date is now a multi-part field typed or stepped part by part, with spinning drums for day, month and year (month names when the language writes them in words, numbers otherwise, leap years included); changing the signature's language reformats the chosen date at once, and the language menu sits on the ink-and-size bar.

## [0.9.0] - 2026-11-21 10:10

### Added
- **A signature's words in the document's language.** "Read and approved" and the line of the place and the date are written in the language chosen for the signature, whatever Feuille's: French, English, German, Spanish, Italian, Portuguese or Dutch, each with its usual turn ("Fait à Lyon, le 21/11/2026", "Lyon, den 21.11.2026", "Done at Lyon, on 21 November 2026") and its way of writing the date. Each signature keeps its language.
- **How much of an update is downloaded**: the Updates settings page says the size received and the whole, with a bar.
- **The update button becomes its download bar**: after Install, the button turns into a bar that fills as the update downloads, then into Restart, in one smooth change.

### Changed
- **Ink that lands like ink.** A fountain pen's pools are drops, each its own shape and drawn out along the stroke, not circles; a tight loop's top is the flat edge of the nib, as a broad pen writes it; and every pen's curves stay smooth in tight turns, without the corners they showed.
- **A drawn signature looks written in ink.** Each nib lays its own ink: a ballpoint that a dry ball now and then pales, scratches or breaks where the hand runs fast; a fountain pen's translucent ink pooled where the nib lands and lifts; a felt pen's grain and streaks; a brush's. The ink darkens where the hand slows and where two strokes cross, a stylus's pressure widens and darkens the line, and its lean lays the side of a felt's or a brush's tip and turns a fountain pen's nib with the hand. The pad shows the ink as it will be placed, without the light lines it drew where a stroke crossed itself or between its pieces.

### Fixed
- **A placed signature is one mark.** A drag on its ink, its mention or its date moves all of it, and Delete removes all of it. Delete also removes the chosen mark on a document of one page, where it did nothing.
- **`nix run github:sachahjkl/feuille` works.** The flake fetched from GitHub had no gui_toolkit (a GitHub tarball holds no submodule), and the build stopped at once; it now takes the toolkit from an input of its own.

## [0.8.0] - 2026-11-19 16:24

### Added
- **Several signatures, exported and imported.** The signature's dialog keeps as many signatures as you need (yours, your initials, a drawn one and a typed one) in a row at its top: click one to use it, + adds one, the bin removes one. Every change is kept, with nothing to save. Export writes them all to a `.signatures` file, and import adds those of such a file, without the ones you already have.

## [0.7.0] - 2026-11-19 14:45

### Added
- **Sign a document (S).** Type your name in one of five script hands, slanted, with a pen's weight and a flourish; or draw it on a pad with a ballpoint, a fountain pen, a felt pen or a brush, whose ink thins when you go fast and tapers at its ends. Add "Read and approved" above it and the place and the date under it. The dialog shows the signature as it goes on the page; then it follows the pointer, and a click puts it on each page that asks for it. The signature is kept for next time, and a typed one embeds only its letters in the saved copy.

## [0.6.0] - 2026-11-19 12:03

### Added
- **Move, restyle or remove a mark.** With a tool on, drag a text or a shape to move it; the mark you took is outlined, the style bar changes it at once, and Delete removes it (no longer the page under it).
- **Draw on a page.** Rectangles, ellipses to circle something, lines, arrows, the pen and the highlighter (R, E, L, A, P, H): drag on the page to draw; the colour, the width and the fill in the toolbar. The highlighter is translucent, and the words under it stay readable. Like the texts, the shapes become part of the page in the saved copy.

## [0.5.0] - 2026-11-19 10:23

### Added
- **PDF thumbnails in the file managers.** Windows Explorer and the Linux file managers show each PDF as its first page, the form layer hidden. The install sets it up (a box of its own, on by default): on Windows Feuille writes its own small provider beside the program, which it carries inside, so nothing else is installed.

## [0.4.0] - 2026-11-17 21:28

### Added
- **Put text on a page.** The Text tool (T): a click places a text where you want it, in sans, serif or mono, bold or italic, the size and colour you choose, on no background or on white, yellow or black to hide what is under it. A click opens it again; it turns, moves and goes with its page, and undoes like any edit.
- **Print.** Ctrl+P opens the system's print dialog, with the page range and the copies; the pages print as they are shown, the form layer hidden unless it is drawn.
- **Open PDF files with Feuille.** The install puts Feuille in the file managers' Open with, and can make it the application of PDF files (on Windows, the Default apps page opens at Feuille).
- **Screen readers**: the pages, the thumbnails, the tools and the status bar have their roles and names, and the Windows build speaks to screen readers.
- **THIRD-PARTY-NOTICES**: the release's archive and the Nix package list the licences of every work Feuille holds, PDFium's included.
- **Feuille remembers the documents**: each PDF opens again at the page and the zoom it showed, the last one opens at the start when no file is given (`general.reopen_last`), and each PDF opened goes to the desktop's recent files.
- **Pages and recent PDFs in the palette**: `@` goes to a page ("Page 3 of 12", or its number; Ctrl+G), `/` opens a recent PDF (Ctrl+Shift+O).
- **Context menus**: a right click on a page or a thumbnail selects it and opens its menu: turn, move, add a blank page, remove, save the page as a PDF, copy the path, show in folder, open with.
- **The document's file**: Open with another application, Show in folder and Copy the path (Ctrl+Shift+C).
- **The suite's commands**: New window (Ctrl+N), Minimize (Alt+F9), Maximize (Alt+F10), Full screen (F11), Install the update, Restart to update, About, Open the website, Report a problem, Release notes, Open settings folder, Copy the version, the next and previous theme, Compact rows, Animations, and larger, smaller or default text (Ctrl+Alt+=, Ctrl+Alt+-, Ctrl+Alt+0), in the palette and by their keys.
- **Updates by itself once installed**: the installed copy downloads the new version and puts it in place (`update.auto`), on Linux and Windows.
- **In the applications menu, start with the session**: the settings' General page shows these two switches once the copy that runs is the installed one, and they change that install.
- **One window per person**: `feuille file.pdf` while Feuille runs opens the file in that window and brings it to the front; a document with unsaved edits asks first.
- **Install Feuille for you**: `feuille --install`, `--uninstall`, `--status` and `--setup`, the Setup a downloaded copy offers on Windows, and the settings' Installation page. The install puts Feuille in the applications menu with its icons and on the PATH; in a Windows terminal, `feuille` gives these commands their output and exit code.

### Changed
- **The PDF engine is inside the program.** Feuille no longer needs a PDFium library beside it: one file, on every system, and pages render about three times faster. A saved copy keeps the outlines, the form and the metadata of the file opened; a removed page leaves the file for good.
- **A larger logo.** The leaf fills its square: in the taskbar, the dock and the menus it stands as large as its neighbours.
- **The window's own buttons**: Feuille's title bar ends with minimise, maximise or restore, and close, in place of its close button alone.

### Removed
- **Changing the words of a text block.** It worked only where the document's font held the new letters, and moved nothing around them; putting text on the page replaces it.

### Fixed
- **The window is Feuille's from its first frame**: the desktop groups it with its launcher and shows its icon.
- **The emoji font setting is read**: the file named in `appearance.text.emoji_font` draws the emoji from the next start.
- **The system's title bar is offered only where it exists**: the setting is hidden on a Wayland compositor that draws no title bars.
- **The file dialog setting is obeyed**: `general.file_dialog` chooses the system's dialog or the toolkit's again, and the dialogs remember their folder and size.

## [0.3.0] - 2026-11-17 19:28

### Added
- **Thumbnails.** Every page small beside the document (Ctrl+B): a click shows it, a drag moves it.
- **Change the words.** Double-click a text block: a field opens over it with its words; Enter changes them in the PDF. Feuille says when the font may lack a new letter.
- **Arrange the pages.** Turn a page (Ctrl+R), remove it (Delete), add a blank page or the pages of another PDF after it, move it (Alt+Up, Alt+Down, or drag its thumbnail), save it alone as a PDF (Ctrl+E). Every edit undoes and redoes (Ctrl+Z, Ctrl+Shift+Z); Ctrl+S saves a copy, and leaving unsaved edits asks first.

## [0.2.0] - 2026-11-17 17:40

### Added
- **Windows.** Feuille runs on Windows 10 and 11 (x64): unzip the archive and start feuille.exe. Each archive, Windows and Linux, carries PDFium beside the program: nothing else to install.

## [0.1.0] - 2026-11-17 11:02

### Added
- **The whole window.** Feuille's own warm theme in the machined finish, its title bar, light and dark; every setting in the window (Ctrl+,), from the look and the keys to the language (English, French); every command at Ctrl+K and the keys at F1; the page number in the status bar; a licence page; updates checked from the settings.
- **Open and read a PDF.** The pages in one column: scroll, zoom with Ctrl+wheel or the zoom buttons, fit to the window. Open with Ctrl+O, from the command line, or by dropping a file on the window.
- **Nothing on the page blocks it.** Signatures, annotations and form fields are hidden when a PDF opens, so nothing takes the page or asks for input; Ctrl+L shows them as a picture. A protected PDF asks for its password in the window.
- **feuille's mark.** An autumn maple leaf in flight: the program's icon, the README's picture and the project's image.

[0.24.4]: https://github.com/sachahjkl/feuille/releases/tag/v0.24.4
[0.24.3]: https://github.com/sachahjkl/feuille/releases/tag/v0.24.3
[0.24.2]: https://github.com/sachahjkl/feuille/releases/tag/v0.24.2
[0.24.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.24.1
[0.24.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.24.0
[0.23.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.23.0
[0.22.5]: https://github.com/sachahjkl/feuille/releases/tag/v0.22.5
[0.22.4]: https://github.com/sachahjkl/feuille/releases/tag/v0.22.4
[0.22.3]: https://github.com/sachahjkl/feuille/releases/tag/v0.22.3
[0.22.2]: https://github.com/sachahjkl/feuille/releases/tag/v0.22.2
[0.22.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.22.1
[0.22.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.22.0
[0.21.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.21.0
[0.20.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.20.0
[0.19.2]: https://github.com/sachahjkl/feuille/releases/tag/v0.19.2
[0.19.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.19.1
[0.19.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.19.0
[0.18.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.18.0
[0.17.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.17.1
[0.17.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.17.0
[0.16.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.16.1
[0.16.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.16.0
[0.15.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.15.1
[0.15.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.15.0
[0.14.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.14.1
[0.14.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.14.0
[0.13.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.13.0
[0.12.2]: https://github.com/sachahjkl/feuille/releases/tag/v0.12.2
[0.12.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.12.1
[0.12.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.12.0
[0.11.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.11.0
[0.10.1]: https://github.com/sachahjkl/feuille/releases/tag/v0.10.1
[0.10.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.10.0
[0.9.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.9.0
[0.8.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.8.0
[0.7.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.7.0
[0.6.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.6.0
[0.5.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.5.0
[0.4.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.4.0
[0.3.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.3.0
[0.2.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.2.0
[0.1.0]: https://github.com/sachahjkl/feuille/releases/tag/v0.1.0
