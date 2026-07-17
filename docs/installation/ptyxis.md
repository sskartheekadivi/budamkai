---
layout: default
title: Ptyxis Installation
---

# Ptyxis

Budamkai ships a palette file under `themes/ptyxis/budamkai.palette`
in the JSON format read by Ptyxis.

Tested with Ptyxis 0.x (GNOME 47+). The palette schema is documented
in the Ptyxis source at `src/ptyxis-palette.c`.

## Installation

**1. Copy the palette file into Ptyxis's user palette directory:**

```sh
mkdir -p ~/.local/share/ptyxis/palettes
cp /path/to/budamkai/themes/ptyxis/budamkai.palette \
   ~/.local/share/ptyxis/palettes/budamkai.palette
```

Or symlink to keep it in sync with future updates:

```sh
mkdir -p ~/.local/share/ptyxis/palettes
ln -s /path/to/budamkai/themes/ptyxis/budamkai.palette \
      ~/.local/share/ptyxis/palettes/budamkai.palette
```

**2. Apply in Ptyxis:**

Open Ptyxis → Preferences → Profiles → (your profile) → Color Palette,
and select **Budamkai** from the list.

Ptyxis re-reads the palettes directory on each preferences open;
no restart is needed after copying the file.

## Palette

16-color ANSI palette used by the file:

| Index | Role | Hex |
|-------|------|-----|
| 0 | Black | `#090A0C` |
| 1 | Red | `#F7768E` |
| 2 | Green | `#86B558` |
| 3 | Yellow | `#E0AF68` |
| 4 | Blue | `#698DDA` |
| 5 | Magenta | `#A381E3` |
| 6 | Cyan | `#1EACC7` |
| 7 | White | `#949CBB` |
| 8 | Bright Black | `#4A5171` |
| 9 | Bright Red | `#FFA3B5` |
| 10 | Bright Green | `#A3CF78` |
| 11 | Bright Yellow | `#EFC98A` |
| 12 | Bright Blue | `#89ADEE` |
| 13 | Bright Magenta | `#BDA3F0` |
| 14 | Bright Cyan | `#3FCDE6` |
| 15 | Bright White | `#C9D1F0` |

Special colors:

| Role | Hex |
|------|-----|
| Background | `#090A0C` |
| Foreground | `#949CBB` |
| Cursor | `#698DDA` |
