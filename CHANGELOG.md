# Changes

## 3.1.0

- Serialize HTTP and MCP edits, persist retry receipts and reject stale revisions.
- Mirror notes as Markdown with YAML metadata, refresh visible workspaces on change and protect owner-locked pages.
- Repair missing and ambiguous wikilinks by source revision and byte offset. Never pick a duplicate by file order.
- Scope routing to exact project tags and return terms, field, source line and revision.

## 3.0.0

- Route a task using a weighted inverted index across titles, headings, tags, links and body text. Excerpts are bounded and ties resolve by page ID.
- Connect a local assistant over stdio. Seven tools cover routing, briefings, daily notes, capture, search, graph traversal and vault health.
- Open Second Brain to test a route, append a daily entry, inspect health issues and copy client settings.
- Share a vault between the editor and local tools. Each write locks the read-modify-save transaction rather than the entire server lifetime.
- Added two optional skill guides, an installer and scheduled verification. Existing page files need no conversion.

## 2.0.0

- Linked editor, structured blocks, project board, graph, backlinks and Markdown export.
