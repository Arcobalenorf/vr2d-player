# 360° VR Video Player

> **Language / 语言:** English | [中文](README.zh.md)

A dual-platform 360° spherical video player supporting both **browser** and **mpv** playback. Drop in any equirectangular panoramic video and explore it immersively — no plugins required.

![Controls Guide](/infographic-en.png)

---

## Files

| File | Description |
|------|-------------|
| `vr2d-player.html` | Browser-based spherical player built with Three.js — just open it |
| `360.lua` | mpv script that adds 360° viewport control to the mpv media player |

---

## Browser Player (vr2d-player.html)

Renders each video frame onto the inside of a sphere using [Three.js](https://threejs.org/). The camera sits at the center and follows your mouse, giving a full 360° panoramic view.

### Features

- Zero install — open `vr2d-player.html` directly in any modern browser
- Drag-and-drop or click-to-select local video files
- Two look modes: hold-to-drag and free-look (mouse always controls direction)
- Scroll-wheel FOV zoom (30°–120°)
- Auto-hiding playback bar at the bottom

### Controls

| Input | Action |
|-------|--------|
| Drag file onto page / click page | Load a local video file |
| Mouse drag | Rotate view (hold-to-drag mode) |
| Any keyboard key | Toggle free-look mode (mouse directly steers) |
| Scroll wheel | Zoom FOV (30°–120°) |
| Middle mouse button | Reset FOV to 75° |
| Move mouse to bottom edge | Show playback bar |

### Quick Start

1. Open `vr2d-player.html` in Chrome, Edge, or Firefox
2. Drag a 360° video file onto the page, or click to browse
3. The video plays automatically — drag to look around

---

## mpv Script (360.lua)

A Lua script for the [mpv media player](https://mpv.io/) that applies mpv's built-in `v360` filter to convert equirectangular video into a perspective view in real time.

### Features

- `F1` toggles 360° mode on/off without affecting normal playback
- Arrow keys for precise ±5° rotation steps
- Mouse free-look mode (`F2`)
- Scroll-wheel FOV adjustment

### Installation

Copy `360.lua` into mpv's scripts directory:

```
# Windows
%APPDATA%\mpv\scripts\

# macOS / Linux
~/.config/mpv/scripts/
```

### Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `F1` | Toggle 360° mode on / off |
| `F2` | Toggle free-look (mouse steers view) |
| `←` / `→` | Rotate horizontally (5° per press) |
| `↑` / `↓` | Rotate vertically (5° per press) |
| Scroll up | Zoom in (decrease FOV) |
| Scroll down | Zoom out (increase FOV) |

### Quick Start

1. Place `360.lua` in mpv's scripts directory
2. Open any 360° video with mpv
3. Press `F1` to enable 360° mode
4. Press `F2` then move your mouse to look around freely

---

## Supported Video Format

Both tools are designed for **equirectangular** (2:1 aspect ratio) 360° videos — the standard output format from VR cameras and 360° video platforms such as YouTube 360°.

Supported container formats depend on the browser or mpv's decoder: `.mp4`, `.mkv`, `.webm`, and most common formats work out of the box.

---

## Dependencies

| Tool | Dependency |
|------|------------|
| `vr2d-player.html` | Modern browser (Chrome 80+ / Edge / Firefox) — Three.js r160 loaded via CDN |
| `360.lua` | [mpv](https://mpv.io/) with `libavfilter` / `v360` filter support |

---

## License

MIT
