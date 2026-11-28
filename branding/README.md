# Branding

App icon, based on a hand-drawn sketch of a mouse holding a book.

| File | Use |
|---|---|
| `logo.svg` | The app icon at every size: hand-drawn mouse reading a red book (black ink, white fill) |
| `logo-tile-small.svg` | Earlier icon: retro platinum tile with the book |
| `logo-tile.svg` | Earlier alternative: tile with the mouse |
| `logo-line.svg` | Line-art alternative, transparent background |

Hand-drawn logo: ink `#000000`, fill `#FFFFFF`, book `#FF8080`. Tile palette: tile grey `#DDDDDD`, bevel `#FFFFFF` / `#888888`, background lavender `#CCCCFF`, book `#D1564D`, ink `#1a1a2e`.

## Preview

`preview.template.html` shows all variants at several sizes. Build a self-contained `preview.html` (SVGs inlined) with:

```powershell
./branding/build-preview.ps1
```

`preview.html` is generated and not committed.

## Using the icon

- `tools/export-icons.sh` renders `data/icons/hicolor/` (all PNG sizes and the scalable SVG) from `logo.svg`. Needs ImageMagick with librsvg.
- `data/io.github.altay301.Nezuyomi.desktop` is the launcher entry; the file name equals the GTK application id, which is how Plasma on Wayland matches the window to the icon.
- `tools/install-desktop.sh` installs both for the current user under `~/.local/share` (no root) and points the launcher at this checkout's release binary.
- The app sets the same icon name as default window icon and also searches `data/icons` of the source tree, so `cargo run` shows it without installing.
