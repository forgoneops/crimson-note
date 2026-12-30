<p align="center">
  <img src="assets/logo-icon.png" width="128" height="128" alt="CrimsonNote emblem: faceted ruby-obsidian Soulstone crystal with glowing knowledge-graph threads inside an asymmetric 45-degree chamfered CNC square frame" />
</p>

<h1 align="center">CrimsonNote</h1>

<p align="center">
  <b>Your local-first Second Brain, Knowledge Graph, Kanban Board &amp; MCP Knowledge Router — in a single Blood binary.</b><br>
  Fuses structured block workspaces with linked-thought vaults and a zero-setup stdio MCP server<br>
  so Claude Code, Cursor, Codex, Antigravity, and Hermes read your brain in milliseconds.
</p>

<p align="center">
  <a href="https://github.com/build-on-blood/awesome-blood"><img alt="Written in Blood" src="https://raw.githubusercontent.com/build-on-blood/brand-kit/main/bob-brand-kit/badges/written-in-blood.svg"></a>
  <img alt="100% Blood" src="https://img.shields.io/badge/100%25-Blood%20Latest-DC1F3A?style=flat-square">
  <img alt="Native binary" src="https://img.shields.io/badge/binary-native%20ELF64-090909?style=flat-square&labelColor=80031F">
  <img alt="Zero Electron" src="https://img.shields.io/badge/Electron-0%20MB-2E8B57?style=flat-square">
  <img alt="MCP Ready" src="https://img.shields.io/badge/MCP-Ready%20(7%20Tools)-163020?style=flat-square&color=2E8B57">
  <img alt="UI Audit Grade A" src="https://img.shields.io/badge/UI%20Audit-Grade%20A%20(100)-2E8B57?style=flat-square">
  <img alt="License: Apache-2.0" src="https://img.shields.io/badge/license-Apache--2.0-3a3a3a?style=flat-square">
</p>

<p align="center">
  <a href="#vs-notion-vs-obsidian"><b>vs Notion &amp; Obsidian</b></a> ·
  <a href="#second-brain--mcp">Second Brain &amp; MCP</a> ·
  <a href="#scythed-ui">Scythed UI</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="SPEC.md">Spec</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="#credits--built-with">Credits</a>
</p>

<br>

<p align="center">
  <img src="assets/promo.gif" alt="CrimsonNote v3.1.0 Scythed UI walkthrough: Editor, Knowledge Graph, Kanban Board, and Second Brain Task Router" width="100%">
  <br>
  <sub><b>CrimsonNote v3.1.0:</b> 1.1 MB pure-Blood workspace with Scythed WebGL2 UI — write with <code>/</code> blocks, link with <code>[[wikilinks]]</code>, track on Kanban/Table, sync live to a Markdown vault, and connect any AI agent via locked MCP. (<a href="assets/promo.mp4">Download MP4</a>)</sub>
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top">
      <h3>Structured Blocks + Kanban</h3>
      Write in Edit, Split, or Read mode with a <code>/</code> slash command palette (headings, checklists, callouts, code blocks, tables) and manage work across persistent Kanban and Table views.
    </td>
    <td width="25%" valign="top">
      <h3>Linked Knowledge Graph</h3>
      Native <code>[[wikilinks]]</code>, <code>#tags</code>, live Backlinks inspector, interactive SVG Knowledge Graph, and 1-command portable <code>.md</code> export — zero vendor lock-in.
    </td>
    <td width="25%" valign="top">
      <h3>Built-In Second Brain MCP</h3>
      One command (<code>crimson-note mcp</code>) exposes 7 deterministic Second Brain tools (<code>brain_route</code>, <code>brain_prime</code>, <code>brain_today</code>, <code>brain_capture</code>, <code>brain_search</code>, <code>brain_graph</code>, <code>brain_lint</code>) with 1-click Copy Config.
    </td>
    <td width="25%" valign="top">
      <h3>Native · Zero Electron</h3>
      Compiled natively in Blood (<code>v0.0.28</code>) with zero external packages, zero FFI, zero unsafe, zero GC, and a Scythed WebGL2 film-grain UI verified to <b>Grade A (100/100)</b>.
    </td>
  </tr>
</table>

<br>

<a id="vs-notion-vs-obsidian"></a>
## CrimsonNote vs Notion vs Obsidian

CrimsonNote was crafted clean-room using [BloodCraft Anything](https://github.com/forgoneops/blood-craft-anything) to combine the **structured workspace clarity of Notion** with the **local-first linked-vault freedom of Obsidian**, plus a **native Second Brain Router & MCP server** built in from day one.

| **Capability** | **Notion** | **Obsidian** | **CrimsonNote v3.1.0** |
|---|---|---|---|
| **Runtime & Footprint** | ~300+ MB Electron/Chromium + Cloud SaaS | ~250+ MB Electron/Chromium desktop app | **Single native ELF64 binary** (`0` Electron, `0` Chromium, `0` GC, `0` external deps) |
| **Privacy & Ownership** | Cloud-hosted proprietary DB, account required | Local Markdown files, paid Sync/Publish | **100% local-first & offline**, atomic file store + 1-command portable `.md` export |
| **Structured Workspace** | Blocks, `/` slash menu, Kanban/Table databases | Markdown-first (Kanban/DB require community plugins) | **Built-in** Edit/Split/Read, `/` slash menu (9 block types), persistent **Kanban & Table Board** |
| **Linked Knowledge Graph** | Backlinks only, no native graph view | `[[wikilinks]]`, Backlinks, Graph View | **Built-in** native Blood `[[wikilinks]]`, `#tags`, Backlinks inspector & **interactive SVG Graph** |
| **AI Second Brain & MCP** | Paid cloud Notion AI | Requires third-party MCP plugins & Node/Python | **Built-in stdio MCP (`crimson-note mcp`)** with `brain_route` (max 4 notes + 2 skills), `brain_prime`, `brain_today`, `brain_capture`, `brain_lint` + drop-in `skills/` |
| **UI Craft & Hygiene** | Heavy React bundle | Heavy Electron + CSS themes | **Scythed WebGL2 film-grain UI**, asymmetric 45° chamfered geometry, `0` `innerHTML`, **UI Audit Grade A (100/100)**, **WCAG AA 16.82:1**, **Reaproof Grade A** |
| **Where Notion / Obsidian Are Larger** | Real-time multiplayer collab, relational formulas, enterprise permissions, mobile apps | 2,000+ community plugins, Canvas, iOS/Android apps | Focused, single-binary personal workspace + AI Second Brain designed to start in milliseconds and connect to any agent in 10 seconds |

<br>

<a id="scythed-ui"></a>
## Scythed Precision UI

<p align="center">
  <img src="assets/workbench-ui.png" alt="CrimsonNote v3.0.0 Scythed UI: WebGL2 35mm film-grain obsidian-crimson backdrop, 3-pane studio layout, asymmetric 45-degree chamfered geometry" width="100%">
  <br>
  <sub><b>Scythed UI Overhaul:</b> WebGL2 35mm obsidian film-grain &amp; pointer-reactive crimson halo (auto-pauses when hidden / <code>prefers-reduced-motion</code> safe), zero <code>innerHTML</code>, <b>Grade A (100/100)</b> on <code>blood-craft-anything ui-audit</code>.</sub>
</p>

<a id="second-brain--mcp"></a>
## Second Brain &amp; MCP (10-Second Setup)

Open **Second Brain → Local MCP configuration** inside CrimsonNote for 1-click Copy Config, or drop this into Claude Code, Cursor, Antigravity, Codex, or Hermes:

```json
{
  "mcpServers": {
    "crimson-note": { "command": "crimson-note", "args": ["mcp"] }
  }
}
```

<details>
<summary>Codex (TOML) &amp; Hermes (YAML) snippets</summary>

```toml
[mcp_servers.crimson-note]
command = "crimson-note"
args = ["mcp"]
```

```yaml
mcp_servers:
  crimson-note:
    command: crimson-note
    args: ["mcp"]
```
</details>

| MCP Tool | Purpose |
| --- | --- |
| `brain_route` | Deterministic task router returning top <= 4 notes, `#tags`, <= 2 skills & next step |
| `brain_prime` | Compact session-start briefing (active pages, top tags, vault health) |
| `brain_today` | Read or append directly to Today's Daily Note |
| `brain_capture` | Zero-friction inbox or page capture with auto `#tag` & `[[wikilink]]` indexing |
| `brain_search` | Ranked full-text & tag search across your vault |
| `brain_graph` | Live knowledge graph (`nodes`, `edges`, and per-page `backlinks`) |
| `brain_lint` | Vault health audit (orphan pages, broken `[[wikilinks]]`, untagged notes, duplicate titles) |

### Working with a teammate in 3.1.0

Run `serve` and `mcp` with the same `--data-dir`. The browser polls for changes every two seconds while visible. A pending edit keeps its revision; if someone else changes the page first, use **Save copy** rather than overwriting their work.

- **Protect a note:** turn on **Owner lock** in the inspector. MCP can still read the page and append suggestions to Inbox or Daily, but cannot replace the locked text. On unlocked pages, replacement requires an explicit `id`, current `rev` and `content` without a title. This is an application rule, not filesystem access control.
- **Retry safely:** pass a unique `request_id` to `brain_capture` or `brain_today` with `append`. Keep the same arguments and ID after a lost reply. The receipt returns the original page and revision, even after restart. A changed payload conflicts.
- **Verify a match:** `brain_route` filters by a whole tag before scoring. `demo` matches `#demo`, not `#demo-next`. Check `matched_terms`, `field`, `rev` and `line` (1-based; 0 means title). Select a result to inspect the source.
- **Repair links:** open **Second Brain → Workspace health → Link repairs**. Preview the source, create a missing page or pin one of the matching IDs. Ambiguous names never generate backlinks.
- **Keep a Markdown copy:** each commit updates `vault/page-ID.md` with YAML front matter and the original note body. The mirror is one-way. Version `vault/` in Git or open it in your editor; edits there do not update `pages.json` and may be overwritten. Back up `pages.json` privately: it also holds retry receipts, including earlier text.

Included agent skills for instant Second Brain workflows:
- [skills/crimson-second-brain/SKILL.md](skills/crimson-second-brain/SKILL.md)
- [skills/crimson-vault-router/SKILL.md](skills/crimson-vault-router/SKILL.md)

<a id="get-started"></a>
## Get started

Download the latest released **Linux x86_64 binary** from [Releases](https://github.com/forgoneops/crimson-note/releases/latest), or build from source with [Blood](https://blood-lang.org/):

```sh
git clone https://github.com/forgoneops/crimson-note && cd crimson-note
sh install.sh
crimson-note serve 8092     # open http://127.0.0.1:8092/
crimson-note mcp            # run stdio MCP server for any AI agent
crimson-note export-md ./md # export portable Markdown files
```

<a id="credits--built-with"></a>
## Credits & Built With

- **[naveedharri/baalda](https://github.com/naveedharri/baalda)** (Apache-2.0) inspired the live Markdown vault, teammate updates and owner controls.

- **[Blood](https://blood-lang.org/)** ([`anomalyco/blood`](https://github.com/anomalyco/blood)) — systems language & compiler (`v0.0.28`, stdlib only, zero external packages).
- **[BloodCraft Anything](https://github.com/forgoneops/blood-craft-anything)** — clean-room architecture synthesis, `ui-audit` (Grade A 100/100), and `reaproof` (Grade A 100/100).
- **[Blood Browser](https://github.com/context-dot-dev/blood-browser)** — zero-Chromium live screenshot capture for visual verification and promo media.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
