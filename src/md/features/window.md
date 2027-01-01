# The window around the document

The sheet is the brightest surface. Group page travel and scale together, apart from the tools that change a copy.
Use quiet, square controls and lead settings with reading choices. Keep the document outside the interface palette.
Both the workspace and settings use the same App_Look. The palette and contrast remain user choices.

Selection belongs to the thumbnail row. A soft rounded fill keeps the number in the palette's text colour and leaves the sheet intact.
The Document preview shows the current page with the opening preference, independent of Ctrl+L. Reuse a matching
picture or ask the document worker for a thumbnail. The strip never displays a thumbnail with the form layer.

Selecting a mark tool must not move the point the reader intends to mark. Swap the status for style controls in the
same space. A selected page number distinguishes the edit target without painting over the PDF or its thumbnail.

## Purpose

feuille is one of Froment Software's programs and looks and behaves as its siblings (papier, classeur): the toolkit's
machined finish, its own theme, its own title bar, every setting in the window, every command in a palette. A person
who knows one knows the others.

## Decisions

- Everything that is not the document is the toolkit's: the settings page (`prefs_page`), the palette, the keys' sheet,
  the About modal (`ui.about_modal`, with its built-in What's new button and diagnostics), the crash bar, the updater,
  the licence page, the What's new page. feuille gives them its words and its table of actions (`src/actions.fm`),
  nothing more. A need they do not meet goes into the toolkit, not here.
- Leaving Settings cancels the rows of an import that have not applied and commits the active field.
  The shortcut, title bar arrow and open commands use the same exit. Escape keeps Trame's editor-first behavior.
  Final close leaves Settings after shutdown admission, while the registry can still receive the field's edit.
- About reserves the logo's space with a document icon until the logo worker replies. A pointer press and release
  use different frames. Publishing the logo between them must not move What's new away from the pressed point.
- One table of actions: the title bar's tools, the keys, the palette, the sheet and the context menus read it. A tool
  states its act name, so the palette's Shift+Enter shows the button.
- The suite's program commands, by the suite's ids and keys (`src/program_actions.fm`): New window, Minimize
  (Alt+F9), Maximize (Alt+F10), Full screen (F11), the updates, About, the website, Report a problem, Release notes, the
  settings' folder, Copy the version, the themes, Compact rows, Animations, the text's size. One exception: the default
  text size is Ctrl+Alt+0, because Ctrl+0 is the pages' zoom back to the width (the zoom zone's own key).
- The title bar ends with the toolkit's window buttons (minimise, maximise or restore, close); close asks as Quit does
  when the document has unsaved edits. On macOS, Trame reserves space on the left for AppKit's buttons in the
  unified bar. The separate title bar still uses AppKit's buttons. Offscreen windows keep Trame's buttons.
- The macOS menu groups Feuille's commands from the same table as the PDF toolbar. AppKit keeps its standard
  application, editing and window items. Trame binds the menu to its window and updates only changed menu entries.
  The compact menu stays available in the window if Trame cannot install the native menu.
- Trame calls Feuille between complete builds, after the input that preceded each menu command in the poll. A
  document command carries the PDF revision that supplied it. Republishing the menu does not retarget a queued
  command. Feuille checks the current dialog and action state on delivery. A refusal leaves the next command in
  the window's queue; accepting close or restart ends delivery before teardown.
  Page travel and scale stay in the PDF toolbar even when the native menu is installed.
- The document window accepts file drops in both desktop and offscreen sessions. Hover checks for files and offers
  Copy only. Take the completed offer by its event ID; one poll can contain a drop and the next drag's entry.
  The open queue checks a bounded number of suffixes per build and resumes until it finds the first PDF or exhausts
  the offer. An exhausted offer releases its storage and gives the next request its turn. Finder uses no suffix filter.
- The document worker posts the new snapshot. Its callback can run during a UI build. Ask the host to copy the
  latest title and apply it after the build. A native setter can flush the display connection or re-enter the window procedure.
- The palette's own sources (`src/palette_sources.fm`): `@` the pages ("Page 3 of 12", a number goes to that page),
  `/` the recent PDFs ([memory.md](memory.md)). Ctrl+G and Ctrl+Shift+O open the palette on them.
- A right click on a page or a thumbnail selects it and opens its menu (`src/menus.fm`): the page's edits, then the
  file's acts (Copy the path, Show in folder, Open with), and the system's shell actions for the file
  (`ui.Shell_Menu`). Both lists are read off the interface thread when the menu opens.
- The theme "Feuille" is warm: the dark of a wood table, the paper of the light mode, the accent of the logo's leaf. The
  page itself is always white: the engine draws on white, and a PDF's colours are the PDF's.
- The masked opening is a preference (`view.form_layer`, off): a person who wants the layer at every open says so once.
  Ctrl+L changes it for the document shown only; the next document opens as the preference says.
- A licence supports the program and unlocks nothing. Everything is in the one version.
- The Licence page shows a seven-day trial for the installed profile. Expiry leaves saving, closing and activation available.
  Tests, captures and temporary profiles keep the licence in memory and never start the trial clock.
- Updates: the toolkit's updater. The installed copy updates by itself (`update.auto`, the install read by
  `prefs_page.Install`, on Linux and Windows); another copy updates when the settings' Check now asks. Nix manages its copy.
  On macOS, Trame checks bundle eligibility and installs the whole signed release payload on a worker.
  The badge, settings and menu ask before discarding PDF edits or an open text draft.
  Finish shutdown and keep the last PDF, page and zoom before Trame reopens the installed bundle.
  The first install is [desktop.md](desktop.md).
  Verify the Trame pin with its signed-DMG fixture. On Apple Silicon, cancel restart with edits, save a copy,
  and check that the replacement opens that copy at the same page and zoom.
- The file dialogs remember their folder and size (`ui.file_dialog_memory`); `general.file_dialog` chooses the system's
  or the toolkit's, as in every program of the suite.

## The pictures

The captures select dark mode unless a scene requests light mode. The desktop theme must not change the reference images.

The README's and the site's pictures are the program's own frames: `src/shots_test.fm`, opt-in, in the headless
session (the software renderer, the fonts compiled in), on a sample form the tests' writer makes
(`src/fixture/sample.fm`). `feuilletool shots` makes them again after a change of the window.
