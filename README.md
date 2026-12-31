# vein

An Excalidraw-inspired ASCII/Unicode diagramming TUI written in [Blood](https://github.com/anomalyco/blood).

Sketch architecture diagrams, flowcharts, and freehand notes straight in your terminal — then copy them as crisp Unicode/ASCII art into READMEs, PRs, or code comments, or export clean SVG and `.vein.json` files.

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

- **Shapes & Tools** — Select, Box, Diamond/Decision node, Text label, Line, Arrow (orthogonal or straight), and Freehand **Braille pencil** (2×4 sub-cell resolution with ASCII fallback).
- **Smart Junction Merging** — Overlapping box borders and orthogonal lines merge automatically (`├`, `┤`, `┬`, `┴`, `┼`, sharp `┌─┐`, rounded `╭─╮`, or plain ASCII `+-|`).
- **Interactive Editing** — Select, drag/move, bottom-right corner resize handle (`◆`), duplicate, z-order (`[` / `]`), inline label editing, pan with mouse wheel or middle/right-drag, and full undo/redo history (up to 64 snapshots).
- **Mouse + Keyboard-First** — Full SGR/pixel mouse tracking via `pkg/terminal` and `pkg/tui`, plus complete Vim-friendly keyboard navigation and crosshair drawing.
- **Export & Persistence** — One-key copy to clipboard (OSC 52), headless CLI export to **Unicode**, **Rounded**, **ASCII**, or **SVG**, and human-readable `.vein.json` save/load.
- **Single Native Binary** — Compiles to a ~1.3 MB binary with zero runtime dependencies.

## Build & Run

Requires the [Blood toolchain](https://github.com/anomalyco/blood) (`v0.0.28+`) and Clang 16+:

```sh
blood check
blood test
blood build
./vein
```

Open an existing diagram:

```sh
./vein examples/architecture.vein.json
```

Headless export (great for docs/CI):

```sh
./vein export examples/architecture.vein.json --format rounded
./vein export examples/architecture.vein.json --format ascii
./vein export examples/architecture.vein.json --format svg -o architecture.svg
```

## Controls

| Key / Input | Action |
|---|---|
| `1`–`7` | Switch tool: Select, Box, Diamond, Text, Line, Arrow, Pencil |
| Mouse drag | Draw shape/stroke, move selected shape, or resize `◆` corner |
| Wheel / Right-drag | Pan canvas |
| `h j k l` / Arrows | Move cursor (`Shift+Arrows` or `H J K L` nudges selected shape) |
| `Space` / `Enter` | Select under cursor, or start/finish drawing shape |
| `i` | Edit label of selected box, diamond, or text |
| `d` / `Del` / `Backspace` | Delete selected shape |
| `Ctrl+D` | Duplicate selected shape |
| `[` / `]` | Send backward / bring forward |
| `c` | Cycle color palette |
| `t` | Cycle style (`unicode` → `rounded` → `ascii`) |
| `g` | Toggle dot grid |
| `o` | Toggle orthogonal / straight arrows |
| `u` / `Ctrl+Z` | Undo |
| `r` / `Ctrl+Y` | Redo |
| `y` / `Y` | Copy Unicode / ASCII diagram to clipboard (OSC 52) |
| `e` / `E` / `S` | Export Unicode / ASCII / SVG to a file |
| `Ctrl+S` / `Ctrl+O` | Save / open `.vein.json` |
| `?` | Toggle help overlay |
| `Esc` | Cancel current action / deselect / close modal |
| `q` / `Ctrl+C` | Quit |

## Project Layout

- `doc.blood` — Pure document model, shapes, hit-testing, move/resize, z-order, undo/redo history, and unit tests.
- `render.blood` — Pure cell-buffer rasterizer with junction merging, diamond/box rendering, orthogonal arrows, and 2×4 Braille freehand drawing.
- `format.blood` — Unicode/Rounded/ASCII text export, standalone SVG export, OSC 52 clipboard encoding, and `.vein.json` serialization.
- `app.blood` — Interactive `pkg/tui` editor, toolbar, status bar, modal overlays, mouse/keyboard handlers, and headless TUI frame test.
- `main.blood` — CLI entry point for interactive TUI and `vein export`.
- `examples/architecture.vein.json` — Sample architecture diagram shown above.

## Notes

Blood is currently in early pre-alpha development (`v0.0.28`), so future Blood toolchain updates may require minor syntax/API updates (`blood rewrite`).
