# Pure-Formula port

## Purpose

`src_fm/` provides a standalone pure-Formula implementation of feuille (`build/feuille_fm`).
It removes Odin, C, Rust (`hayro`), and Zig dependencies.
It links only against Formula's standard library (`formula:compress`, `formula:memory`, `formula:os`, `formula:strings`, `formula:format`) and the pure-Formula `gui_toolkit` collection (`gt:*`).

## Design decisions

- **Single-pass PDF 1.4-1.7 engine (`src_fm/pdf.fm`)**:
  - Parses `%PDF-X.Y` headers, `startxref`, `xref` tables (with `/Prev` chains and an indirect-object fallback scanner), `trailer`, indirect objects (`N G obj ... endobj`), dictionaries, arrays, literal and hex strings, names, and streams.
  - Decompresses `/FlateDecode` streams through `formula:compress.zlib_decompress`.
  - Resolves `/Pages` trees recursively with inherited `/MediaBox` and `/Rotate`, `/Info` metadata (`/Title`, `/Author`), `/Outlines`, and `/Annots`.
  - Interprets content stream operators (`BT`, `ET`, `Tf`, `Td`, `TD`, `Tm`, `T*`, `Tj`, `TJ`, `re`, `m`, `l`, `rg`, `RG`, `g`, `G`, `w`, `cm`, `f`, `F`, `f*`, `S`, `s`, `B`, `W`, `n`, `q`, `Q`) for text extraction and software RGBA8 rasterization onto `gt:render`.
  - Writes valid PDF 1.4 files (`pdf_write`) with exact 20-byte `xref` offsets, optional `/FlateDecode` stream compression via `formula:compress.zlib_compress`, page rotation, page ordering, and persisted annotations (`/Highlight`, `/Text`, `/Stamp`, `/Square`).
- **Stable page identity (`uid`)**:
  - Each page receives a monotonic `uid`.
  - Annotations bind to `page_uid`, so page reorders and deletions never misassign annotations.
  - Render and thumbnail caches key on `(page_uid, rotation, revision, width, height)`.
- **Non-blocking worker model (`gt:tasks`)**:
  - Document loading (`TASK_CH_LOAD`), full-text search (`TASK_CH_SEARCH`), and atomic PDF export (`TASK_CH_EXPORT` via `gt:fsx.write_file_atomic`) run on background worker threads.
  - The interface thread polls results without blocking and cancels stale requests via per-channel serials.
  - Teardown calls `tasks.pool_cancel_and_wait` on every channel before releasing document or export memory.
- **Bounded memory and `O(visible)` frames**:
  - The sidebar thumbnail strip uses `gt:ui.virtual_list` and a fixed-size LRU thumbnail cache (`24` slots) drawn with `gt:ui.image_box`.
  - Steady-state frames at `1280x720` perform zero heap allocations and touch only visible widgets, even on 200-page documents.
- **Headless verification**:
  - `--frames=N`, `--seed=N`, and `--bench` execute strictly in memory with `gt:host` headless mode and open zero OS windows.

## Refused alternatives

- Linking `hayro` or PDFium through FFI: reintroduces Rust/C toolchains and breaks static single-compiler Formula builds.
- Rendering all thumbnails eagerly on open: scales linearly with page count and stalls large documents.
- Editing PDF bytes in place: corrupts cross-reference offsets and complicates undo/redo; rebuilding the PDF from the in-memory `Pdf_Document` keeps export deterministic and atomic.
