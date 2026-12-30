# CrimsonNote 3.1.0

A single local executable for linked Markdown pages and project planning. No account or package installation is required.

## Run

    ./crimson-note serve 8092

Open http://127.0.0.1:8092/ in a browser with JavaScript enabled. Stop the foreground server with Ctrl+C. To use another workspace:

    ./crimson-note serve 8092 --data-dir /absolute/path/to/notebook

Only the executable is needed at runtime besides the system loader, libc and a browser. The HTTP server, page store, validation, search and block parser use Blood and its standard library. The executable serves CSS, SVG and native browser JavaScript embedded in ui.blood, style.blood and cover.blood. No package installation, network account, external scripts or asset server is required.

## Write and navigate

- Create a page with New page or Ctrl/⌘+Enter. Change Parent in Edit or Split to nest it. Deleting a page moves its children up a level. Read shows the finished page. Ctrl/⌘+E toggles editing.
- Type `/` at the start of a line or after whitespace. Filter the list, use arrows and Enter, or click a block. Escape dismisses it. Available blocks: three heading levels, checklist, callout, fenced code, table, divider and wikilink. Preview supports a line-based Markdown subset and literal HTML text, not arbitrary markup. Tick tasks in Read or Split.
- Write `[[Page title]]` to link a page. Lookup trims whitespace and ignores case; only unique matches become edges. Missing and ambiguous references remain text until repaired. Choosing a candidate pins `[[Title @id:42]]` to that ID and folded title. The suffix is reserved. Renaming a target does not rewrite other notes. Tags such as `#fieldwork` and `#print-edition` are indexed from the body. Backtick spans and triple-backtick fences are excluded from indexing.
- The sidebar filters pages by tag. Ctrl/⌘+K searches all titles and bodies. Use arrow keys and Enter to open a result. The inspector links to sources and headings and reports word and block counts. A table counts as one block.
- Graph: activate a page to open it or a tag to filter the map. Tab to a node and press Enter or Space. Use +, − and Fit for zoom. Board: choose Kanban or Table. Click a status action to cycle Backlog → In Progress → Done → Backlog. All views share the same pages.
- Edits save after 550 ms idle. Ctrl/⌘+S saves immediately. Wait for Saved locally before closing. On a conflict, save a copy or copy your draft before reloading.

## Portable files

Use the download control in the page toolbar or run:

    ./crimson-note export-md 1 > page-1.md
    ./crimson-note export-md ./archive --data-dir /absolute/path/to/notebook

A positive numeric ID prints one document. A directory operand creates a new private directory with one `page-ID.md` per page. Its parent must exist. Existing directories are never overwritten. The second form keeps relative links navigable across the export. Each document includes title, ID, parent, revision and board status as front matter. Resolved links become standard relative Markdown links. Code, tags and unresolved titles stay in the text. Keep the original data file for an exact backup, including unused IDs.

## Storage and privacy

The default file is ~/.local/share/crimson-note/pages.json. The directory is created privately if missing. The first run seeds six pages. An empty collection stays empty. A sibling lock serializes initialization and each write across the UI and stdio clients. Each change validates the tree and atomically replaces the flushed JSON file. Invalid workspaces are not reset. This is a plaintext notebook, not encrypted storage. Stop the app before copying or restoring pages.json. Use a private directory on a trusted machine. The loopback service has no login; other local processes can reach it. Do not expose it through a proxy. The workspace is read and written in full, intended for personal collections, not a shared database.

Pages from version 1 without a status open in Backlog. No migration command is required. The index is computed from a snapshot, not kept in a second database. Older pages default to `owner_locked: false`.

`pages.json` is authoritative. A generation and optional retry receipt commit with the page. A pending marker in `pages.json.changes` precedes publication. Under the same sibling lock the writer durably replaces each changed `vault/page-ID.md`, removes the deleted page, updates reparented children and finally publishes the generation to pollers. Individual files are atomic, not a multi-file filesystem transaction. A post-commit mirror error returns 503; startup, polling or the next mutation replays pending sync from JSON. On first use, provide an empty or absent `vault/`. An existing unmanaged directory with files is not adopted. Markdown includes id, title, parent, status, rev, tags and owner_locked. It is not imported. Back up the JSON file privately; receipts preserve original replies and can outlive page deletion.

## HTTP

Use application/json for POST and PUT. Page fields: id, title, content, parent (0 for root), rev, status, owner_locked. Titles allow up to 512 UTF-8 bytes, bodies up to 512 KiB, requests up to 4 MiB.

    GET    /api/health              service identity and status
    GET    /api/changes?since=12    {rev,changed}; workspace cursor, not a page revision
    POST   /api/repair              {"id":1,"rev":2,"offset":0,"choice":3}; omit choice to create
    GET    /api/pages               page array
    GET    /api/search?q=...        matching page array
    POST   /api/pages               {"title":"Draft","content":"## Notes","parent":0}
    PUT    /api/pages/:id           {"rev":1,"content":"Revised"}
    DELETE /api/pages/:id           optional If-Match: "2"
    GET    /api/graph               {nodes,edges,mentions}; string page IDs and #tag IDs
    GET    /api/pages/:id/backlinks incoming pages: id, title, snippet, zero-based line
    GET    /api/pages/:id/export.md text/markdown with relative links
    PUT    /api/pages/:id           {"rev":1,"status":"In Progress"}
    POST   /api/preview             JSON string to typed block array

POST returns 201 and a page. PUT preserves omitted fields. Send the revision on edits or an If-Match header on edits and deletes to detect stale writes (409). PUT requires a revision (428 if missing). Legacy DELETE without If-Match is unconditional. Invalid parent trees return 422.

Mentions identify the source id and rev, one-based line, absolute UTF-8 byte range [offset,end), snippet, kind and sorted candidate IDs. Repair recomputes the mention under lock. Node fields are id, kind and label. Edge fields are source, target and kind. A parent edge points to a child; wikilink and tag edges point from the mentioning page to the target. Backlinks list each other source page once, with its first matching line. An unsupported status returns 422.

## Second Brain

    GET    /api/brain/prime          active pages, frequent tags, counts
    GET    /api/brain/route?task=winter&project=fieldwork
    POST   /api/brain/route          {"task":"Find the survey","project":"fieldwork"}
    GET    /api/brain/today          local YYYY-MM-DD page, id 0 when absent
    POST   /api/brain/today          {"append":"Pack film. #winter","request_id":"daily-1"}
    POST   /api/brain/capture        {"content":"Check proofs","request_id":"idea-1"}
    GET    /api/brain/lint           orphans, broken, untagged, duplicates

`crimson-note mcp` uses newline-delimited UTF-8 JSON-RPC 2.0 on standard input and output, with a 4 MiB frame limit. Send `initialize`, then `notifications/initialized`, then `tools/list` or `tools/call`. `ping` is also available. Tool content is JSON in a text block. Check `isError` before using it. See [the tool table](README.md#what-the-tools-do). No authentication or vault encryption is added by the protocol.

Daily reads never create pages. Date selection uses local time, falling back to UTC if the time zone is unavailable. An untitled capture appends to Inbox. Duplicate journal titles block appends until resolved. A titled capture creates a new page except for Inbox. `brain_capture` with id, rev and content instead of title replaces only the body. `owner_locked` rejects agent replacements and same-title shadow captures; journal appends remain possible. Supplying `request_id` (1 to 256 UTF-8 bytes) on a write makes the original reply replayable. Reuse across tools or with changed arguments conflicts. Omission requests a fresh operation.

Ranking uses the strongest occurrence of each term in each page: title 12, tag 9, heading 6, wikilink 4, body 1. Task terms count twice. Only unique links get link weight. Project is an exact folded tag with optional leading #, applied before scoring. There is no fallback. The first matched term identifies the cited field and line (1-based body or 0 for title) at the returned revision. Up to 64 distinct terms per input are considered. Common stopwords and code spans are excluded. Results break ties by ID. Excerpts are at most 180 bytes each. Orphans have no parent, child or resolved incoming or outgoing link to another page. Self-links do not count. Lint reports duplicate IDs beyond the lowest ID per title and counts repeated unresolved targets only once per source.

## Build

    blood check
    blood lint
    blood lint --dead --entry crimson_note.main
    blood test
    blood build -o ./crimson-note
    ./crimson-note html > "$TMPDIR/crimson-note.html"
    blood-craft-anything ui-audit "$TMPDIR/crimson-note.html"
    blood-craft-anything reaproof ./crimson-note

Build with Blood 0.0.28. Use a compiler driver with the vectorization fix for optimized distribution builds. The promo files in assets/ show a disposable workspace, not private notes.