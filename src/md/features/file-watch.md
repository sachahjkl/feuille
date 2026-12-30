# The document followed on the disk

## Purpose

Another program can write the PDF that feuille shows: a printer driver, a LaTeX build, a sync client. Without help, the
person sees an old version and does not know it. feuille follows the document's file and opens the new version.

## Decisions

- **Follow the parent folder through Trame's interface watch.** A program can save by renaming a temporary file over
  the old one. A file watch can stay attached to the old file. A folder watch sees the rename.
- **Keep the watch when another document in the folder opens.** A new native watch reports the folder after
  activation. This covers writes between the first read and activation. For a retained folder, a successful open
  requests its own check: earlier reports can already have been used for the previous document. A saved copy
  becomes the file shown, so it also gets its own check and identity.
- **A change is the file's stamp, not an event.** The worker compares the stamp with the last known stamp. A read or
  save sets this baseline (`Snapshot.stamp`). An external stamp advances it once, so later reports for the same
  version do not repeat the warning or retry a failed read. A write to another file does not reload the document.
- **The stamp is taken before the read.** A write that ends between the stamp and the read gives a newer stamp in the
  next event: the file is read again, never kept stale.
- **A document without edits opens again; an edited one is not touched.** The edits are a list over the version read
  (page-edits.md): applied to another version, they can point at pages that are not there. The status bar says that the
  file changed, and the edits stay on the version opened before. A save writes the version shown, as before.
- **A text draft delays the reload, not the notice.** Check the file stamp while the text field is open. If the file
  changes, show the notice and keep the field. If the person cancels the draft, reload a clean document. If they
  submit an edit, wait for the worker's snapshot before deciding whether the document is still clean.
- **File names follow the host's syntax.** A backslash in a POSIX PDF name is part of the name. The folder watch and
  the save dialog use the same parent and file name.
- **A failed read keeps the document shown** (`app_open_file`): a file read in the middle of another program's write
  says so, and the end of that write opens it again.
- **A report marks the document for a check.** The interface waits for reads, edits and modal operations to finish.
  At most one stamp check is in flight. A report during that check requires another check. Each successful open has
  a new identity, even when the path is the same. A reply for an earlier identity cannot act on the new document.
- **The application pool checks the stamp.** Reserve the reply before submitting the check. A lost task returns the
  reservation as a retry signal; a closed window disposes of it. Workers never use the application state.
- **Recovery has a limit.** An empty report means the native watch failed. Detach it and allow a bounded number of
  starts for the folder. Admission failures get bounded retries. Closing detaches the watch before shutdown waits.

## Refused

- **Polling the file's stamp on a timer.** It wakes the program for nothing and is late by its period.
- **A question in a dialog ("Open again?").** For a document without edits, nothing is lost by opening it again; a
  question there only interrupts.
