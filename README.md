# vein

An Excalidraw-inspired ASCII/Unicode diagramming TUI written in [Blood](https://github.com/anomalyco/blood).

Sketch architecture diagrams, flowcharts, and freehand notes straight in your terminal — then copy them as crisp Unicode/ASCII art into READMEs, PRs, or code comments, or export clean SVG and durable `.vein.json` files.

> **Roadmap:** This is **v1 (`vein-cli`)** — the terminal edition. A **v2 desktop app** built on the same pure document/rendering core is planned later.

```text
                                          ╱─────────╲
╭──────────╮       ╭────────────╮        ╱           ╲
│  Client  ├──────▶│ API Server ├──────▶◇   Cached?   ◇
╰──────────╯       ╰────────────╯        ╲           ╱
                                          ╲─────────╱
                                               │
                                               │ miss
                                               ▼
                                         ╭───────────╮
                                         │ Postgres  │
                                         ╰───────────╯
```

## Features

- **Minimal Welcome Menu** — New sessions open a clean vertical obsidian-and-crimson start screen with **New File**, **Open File**, **Profiles**, **Keybinds**, and **Settings** (`↑↓`/`jk` + `Enter`, or direct hotkeys).
- **Drawing Profiles + Custom Profiles (`p`)** — Built-in **Architecture**, **ASCII**, **Flowchart**, and **Sketch** profiles, plus **custom profiles** saved from your current canvas settings (`c` inside the Profiles modal, `d` to delete). The active profile is saved inside `.vein.json`.
- **Settings & Remappable Keybinds (`,`)** — Toggle `Confirm on quit`, `Show welcome menu`, and `Grid on by default`, reset defaults, or rebind any key with conflict checking. Saved atomically to `~/.config/vein/config.json` (current behavior is the default).
- **Obsidian Black & Crimson Red Theme** — Custom truecolor terminal palette with a clean 2-row header and 2-row footer, plus a quit confirmation modal (`y`/`n`, and `Save & Quit` when there are unsaved changes).
- **Shapes & Smart Junctions** — Select, Box, Diamond/Decision node, Text label, Line, Arrow (orthogonal or straight), and Freehand **Braille pencil** (2×4 sub-cell resolution with ASCII fallback). Overlapping box borders and orthogonal lines merge automatically (`├`, `┤`, `┬`, `┴`, `┼`).
- **Interactive Editing** — Select, drag/move, corner resize handle (`◆`), duplicate, z-order (`[` / `]`), inline label editing, pan with mouse wheel or right-drag, and undo/redo history (up to 64 snapshots).
- **Export & Clipboard** — One-key copy to clipboard (OSC 52) and headless CLI export to **Unicode**, **Rounded**, **ASCII**, or **SVG**.
- **Single Native Binary** — Compiles to a ~1.3 MB binary with zero runtime dependencies.

## Build & Run

Requires the [Blood toolchain](https://github.com/anomalyco/blood) (`v0.0.28+`) and Clang 16+:

```sh
blood check
blood test
blood build
./vein
```

Open an existing file or browse a folder directly:

```sh
./vein examples/architecture.vein.json
./vein examples/
```

Headless export (great for docs/CI):

```sh
./vein export examples/architecture.vein.json --format rounded
./vein export examples/architecture.vein.json --format ascii
./vein export examples/architecture.vein.json --format svg -o architecture.svg
./vein export examples/architecture.vein.json --format webp -o architecture.webp
```

## Controls

| Key / Input | Action |
|---|---|
| `1`–`7` | Switch tool: Select, Box, Diamond, Text, Line, Arrow, Pencil |
| `p` | Switch profile (Architecture / ASCII / Flowchart / Sketch) |
| `Ctrl+N` / `+ New` | Create a new diagram file |
| `Ctrl+O` / `▤ Open` | Open folder browser (`Enter` open, `Backspace` up, `n` new file) |
| `Ctrl+S` / `↓ Save` | Save diagram atomically (`Shift+Ctrl+S` for Save As) |
| `Mouse drag` | Draw shape/stroke, marquee-select area (`Select` tool), move selection, or resize `◆` corner |
| Wheel / Right-drag | Pan canvas |
| `h j k l` / Arrows | Move cursor (`Shift+Arrows` or `H J K L` nudges selected shape) |
| `Space` / `Enter` | Select under cursor, or start/finish drawing shape |
| `i` | Edit label of selected box, diamond, or text |
| `d` / `Del` / `Backspace` | Delete selected shape |
| `Ctrl+D` | Duplicate selected shape |
| `[` / `]` | Step backward / step forward |
| `{` / `}` | Send to back / bring to front (or `↓Back` / `↑Front` toolbar buttons) |
| `c` / `t` | Cycle color / style (`unicode` → `rounded` → `ascii`) |
| `g` / `o` | Toggle dot grid / orthogonal arrows |
| `u` / `Ctrl+Z` | Undo |
| `r` / `Ctrl+Y` | Redo |
| `y` / `Y` | Copy Unicode / ASCII diagram to clipboard (OSC 52) |
| `e` / `E` / `S` / `w` | Export Unicode / ASCII / SVG / WebP to a file |
| `+` / `-` or `Alt+Arrows` | Resize selected shape width / height |
| `?` | Toggle help overlay |
| `Esc` | Cancel action / deselect / close modal |
| `q` / `Ctrl+C` | Quit |

## Project Layout

- `doc.blood` — Pure document model, profiles, dirty state, shapes, hit-testing, move/resize, z-order, undo/redo, and unit tests.
- `render.blood` — Pure cell-buffer rasterizer with solid interior masking, junction merging, diamond/box rendering, orthogonal arrows, and 2×4 Braille freehand drawing.
- `format.blood` — Unicode/Rounded/ASCII text export, standalone SVG export, OSC 52 clipboard encoding, JSON persistence (backward-compatible), and atomic file saves.
- `browser.blood` — Folder browser directory listing and path helpers (tested on `std.sys.MemFs`).
- `config.blood` — Persistent user settings, custom profiles, and remappable keybinds (`~/.config/vein/config.json`, tested on `std.sys.MemFs`).
- `app.blood` — Interactive `pkg/tui` editor, obsidian/crimson theme, welcome menu, profiles/settings/browser/quit modals, mouse/keyboard handlers, and headless UI tests.
- `main.blood` — CLI entry point (`vein`, `vein <file>`, `vein <dir>`, `vein export`).
- `examples/architecture.vein.json` — Sample architecture diagram shown above.

## Notes

Blood is currently in early pre-alpha development (`v0.0.28`), so future Blood toolchain updates may require minor syntax/API updates (`blood rewrite`).
