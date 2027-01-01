<p align="center">
  <img src="assets/icon.webp" alt="vein icon" width="88" />
</p>

<h1 align="center">vein</h1>

<p align="center">
  <strong>This is a TUI editor for those who love CLI and TUI way more than normal peeps — not an IDE.</strong><br/>
  An Excalidraw-inspired ASCII/Unicode diagramming TUI written in <a href="https://github.com/anomalyco/blood">Blood</a>.
</p>

Sketch architecture diagrams, flowcharts, and freehand Braille notes straight in your terminal — then copy them as crisp Unicode/ASCII art into READMEs, PRs, or code comments, or export clean SVG and lightweight WebP images.

> **Roadmap:** This is **v1 (`vein-cli`)** — a crisp, diagram-first terminal editor (boxes, diamonds, arrows, junctions). True vector free-draw is planned for the **v2 desktop app** built on the same pure document core.

![vein editor screenshot](assets/editor.webp)

<p align="center">
  <img src="assets/welcome.webp" alt="vein welcome menu" width="49%" />
  <img src="assets/export.webp" alt="vein export menu" width="49%" />
</p>

## Quick Install

Install `vein` with one command (requires `git`, `curl`, and `clang` 16+; installs Blood automatically if missing):

```sh
curl -fsSL https://raw.githubusercontent.com/KumarPrateek16/vein-cli/main/install.sh | sh
```

Then run `vein` from any terminal:

```sh
vein
```

## Export Example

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

- **Minimal Welcome Menu** — New sessions open a clean obsidian-black & crimson-red start screen with **New File**, **Open File**, **Profiles**, **Keybinds**, and **Settings** (`↑↓←→` / `hjkl` + `Enter`, or direct hotkeys).
- **Drawing Profiles + Custom Profiles (`p`)** — Built-in **Architecture**, **ASCII**, **Flowchart**, **Sketch** (Braille dots), and **Simple** (connected line scribbles) profiles, plus **custom profiles** saved from your current canvas settings (`c` inside Profiles, `d` to delete). Active profile persists inside `.vein.json`.
- **Settings & Remappable Keybinds (`,`)** — Toggle `Confirm on quit`, `Show welcome menu`, and `Grid on by default`, reset defaults, or rebind any key with conflict checking. Saved atomically to `~/.config/vein/config.json`.
- **Robust, Persistent Files** — Built-in **folder browser** (`Ctrl+O` or `vein <dir>`), unsaved-change indicators (`●`), **unsaved-changes confirmation** on both quit (`q`) and open, and **atomic saves** (`std.sys.Fs.write_atomic`).
- **Shapes, Marquee Selection & Smart Junctions** — Select, Box, Diamond, Text, Line, Arrow (orthogonal or straight), Freehand **Braille pencil** (2×4 sub-cell resolution with ASCII fallback), and **Eraser** (click/drag to erase with single-step undo). Overlapping borders merge automatically (`├`, `┤`, `┬`, `┴`, `┼`). Click-and-drag empty canvas in `Select` to marquee-select multiple elements and move, delete, duplicate, or recolor them together.
- **Corner & Endpoint Resizing** — Grab any of the 4 crimson `◆` corner handles (or either line endpoint) in any non-Pencil tool, or resize with `+`/`-` and `Alt+Arrows`.
- **Export Menu (`x`) & Clipboard** — Minimalist modal for **Unicode**, **ASCII**, **SVG**, **WebP** (2× HiDPI via `rsvg-convert` + `magick` or `ffmpeg`), and one-key OSC 52 clipboard copy.
- **Single Native Binary** — Compiles to a ~1.3 MB binary with zero runtime dependencies.

## Build from Source

```sh
git clone https://github.com/KumarPrateek16/vein-cli.git
cd vein-cli
blood check
blood test
blood build
install -m 0755 ./vein ~/.local/bin/vein
```

## Usage

```sh
vein                                            # Start with welcome menu
vein examples/architecture.vein.json            # Open a diagram directly
vein examples/                                  # Open folder browser

# Headless export (great for docs / CI)
vein export examples/architecture.vein.json --format rounded
vein export examples/architecture.vein.json --format ascii
vein export examples/architecture.vein.json --format svg -o architecture.svg
vein export examples/architecture.vein.json --format webp -o architecture.webp
```

## Controls

| Key / Input | Action |
|---|---|
| `1`–`8` | Switch tool: Select, Box, Diamond, Text, Line, Arrow, Pencil, Eraser |
| `Mouse drag` | Draw shape/stroke, erase (`Eraser`), marquee-select area (`Select`), move selection, or resize `◆` corner |
| `Wheel` / `Right-drag` | Pan canvas |
| `0` | Center view on diagram (or reset pan to origin) |
| `h j k l` / `Arrows` | Move cursor (`Shift+Arrows` or `H J K L` nudges selection) |
| `+` / `-` or `Alt+Arrows` | Resize selected shape width / height |
| `Space` / `Enter` | Select under cursor, or start/finish drawing shape |
| `i` | Edit label of selected box, diamond, or text |
| `d` / `Del` / `Backspace` | Delete selected shape(s) |
| `Ctrl+D` | Duplicate selected shape(s) |
| `[` / `]` | Step backward / step forward |
| `{` / `}` | Send to back / bring to front (or `↓Back` / `↑Front` toolbar buttons) |
| `p` | Open/cycle profiles (built-in + custom) |
| `,` | Open Settings & custom keybinds |
| `c` / `t` | Cycle color / style (`unicode` → `rounded` → `ascii`) |
| `g` / `o` | Toggle dot grid / orthogonal arrows |
| `u` / `Ctrl+Z` | Undo |
| `r` / `Ctrl+Y` | Redo |
| `x` | Open Export menu (`Unicode`, `ASCII`, `SVG`, `WebP`, clipboard) |
| `y` / `Y` | Copy Unicode / ASCII diagram to clipboard (OSC 52) |
| `e` / `E` / `S` / `w` | Export Unicode / ASCII / SVG / WebP directly |
| `Ctrl+N` / `+ New` | Create a new diagram file |
| `Ctrl+O` / `Open` | Open folder browser (`←`/`h` up, `→`/`l`/`↵` open, `n` new file) |
| `Ctrl+S` / `Save` | Save diagram atomically (`Shift+Ctrl+S` for Save As) |
| `?` | Toggle help overlay |
| `Esc` | Cancel action / deselect / close modal |
| `q` / `Ctrl+C` | Quit (with confirmation & Save & Quit option; `Ctrl+C` exits immediately) |

All menus support **`↑` `↓` `←` `→`** and **`h` `j` `k` `l`**.

## Project Layout

- `doc.blood` — Pure document model, profiles, multi-selection, corner/endpoint resize, z-order, undo/redo, and tests.
- `render.blood` — Pure cell-buffer rasterizer with solid interior masking, junction merging, diamond/box rendering, orthogonal arrows, and 2×4 Braille freehand drawing.
- `format.blood` — Unicode/Rounded/ASCII text export, standalone SVG export, WebP export, OSC 52 clipboard encoding, JSON persistence, and atomic saves.
- `browser.blood` — Folder browser directory listing and path helpers (tested on `std.sys.MemFs`).
- `config.blood` — Persistent user settings, custom profiles, and remappable keybinds (`~/.config/vein/config.json`, tested on `std.sys.MemFs`).
- `app.blood` — Interactive `pkg/tui` editor, obsidian/crimson theme, unified minimal modals, mouse/keyboard handlers, and headless UI tests.
- `main.blood` — CLI entry point (`vein`, `vein <file>`, `vein <dir>`, `vein export`).
- `install.sh` — One-line POSIX installer.
- `examples/architecture.vein.json` — Sample architecture diagram shown above.
- `assets/` — TUI screenshots used in this README.

## License

[MIT](LICENSE) © 2027 Prateek Kumar Singh

## Notes

Blood is currently in early pre-alpha development (`v0.0.30`), so future Blood toolchain updates may require minor syntax/API updates (`blood rewrite`).
