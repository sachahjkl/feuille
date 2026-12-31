# Configuration

feuille's settings are in its window (Ctrl+, or the gear), and in the file `~/.config/FromentSoftware/Feuille/prefs`,
one `name = value` a line. `feuille --pref name=value` overrides one for a run.
On macOS, Feuille keeps its settings and state in `~/Library/Application Support/FromentSoftware/Feuille/`.

The look, the text, the scrolling, the input, the delays, the rendering, the keys, the messages, the language, the file
dialogs and the updates are trame's standard settings: [its docs/settings.md](https://github.com/sachahjkl/trame/blob/master/docs/settings.md).
`general.menu` (in the applications menu) and `general.autostart` (started with the session) show once this copy is the
installed one ([desktop.md](desktop.md)): they act on that install only. `update.auto` updates the installed copy by
itself.
The two desktop integration switches are available on Windows and Linux. Updates are also available on macOS.

feuille's own:

| Name | Default | What it does |
|---|---|---|
| `general.reopen_last` | `true` | If you start Feuille without a file, it restores the last PDF, page and zoom. |
| `view.form_layer` | `false` | Draw the signatures, annotations and form fields when a PDF opens. Off, only the pages' own content is drawn; Ctrl+L shows the layer for one document. |
| `window.width` | `900` | Initial window width in logical pixels. |
| `window.height` | `1000` | Initial window height in logical pixels. |

What feuille remembers beside the settings is in `~/.local/state/FromentSoftware/Feuille/` (Windows:
`%LOCALAPPDATA%\FromentSoftware\Feuille\state\`): `recent.txt`, the recent PDFs; `pages.txt`, the page each showed last;
`zooms.txt`, each one's zoom; `file_dialogs.txt`, `views.txt` and `palette_choices.txt`, the dialogs' and the palette's
memory.
