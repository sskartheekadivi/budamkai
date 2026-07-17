---
layout: default
title: GNOME Terminal Installation
---

# GNOME Terminal

Budamkai ships a dconf installer script under
`themes/gnome-terminal/install.sh`. It creates a new GNOME Terminal
profile without touching any existing profiles.

Tested against GNOME Terminal 3.46+ on GNOME 44/45/46/47.

## Requirements

- `dconf-cli` — usually installed with GNOME Terminal
- `uuidgen` — provided by `uuid-runtime` (Debian/Ubuntu) or `util-linux` (Fedora/Arch)

Check availability:

```sh
command -v dconf && command -v uuidgen
```

Install if missing:

```sh
# Debian / Ubuntu
sudo apt install dconf-cli uuid-runtime

# Fedora
sudo dnf install dconf util-linux

# Arch
sudo pacman -S dconf util-linux
```

## Installation

```sh
bash /path/to/budamkai/themes/gnome-terminal/install.sh
```

The script:

1. Generates a new UUID for the profile.
2. Writes all color keys to `dconf` under `/org/gnome/terminal/legacy/profiles:/:UUID/`.
3. Appends the new profile UUID to the profiles list.
4. Prints the UUID and instructions to set it as default.

No existing profiles are modified.

## Set as default

After running the script, GNOME Terminal will list "Budamkai" in
Edit → Preferences → Profiles. Select it and click "Set as default".

Or from the terminal, using the UUID printed by the script:

```sh
dconf write /org/gnome/terminal/legacy/profiles:/default "'<UUID>'"
```

## Uninstall

Find the profile UUID:

```sh
dconf read /org/gnome/terminal/legacy/profiles:/list
```

Locate the entry where `visible-name` is `'Budamkai'`:

```sh
dconf read /org/gnome/terminal/legacy/profiles:/:UUID/visible-name
```

Remove the profile subtree and the list entry:

```sh
dconf reset -f /org/gnome/terminal/legacy/profiles:/:UUID/
```

Then edit the list key to remove the UUID:

```sh
dconf write /org/gnome/terminal/legacy/profiles:/list "['uuid1', 'uuid2']"
```

## Palette reference

| dconf key | Value |
|-----------|-------|
| `background-color` | `#090A0C` |
| `foreground-color` | `#949CBB` |
| `cursor-color` | `#698DDA` |
| `bold-color` | `#C9D1F0` |
| `palette[0]` (black) | `#090A0C` |
| `palette[1]` (red) | `#F7768E` |
| `palette[2]` (green) | `#86B558` |
| `palette[3]` (yellow) | `#E0AF68` |
| `palette[4]` (blue) | `#698DDA` |
| `palette[5]` (magenta) | `#A381E3` |
| `palette[6]` (cyan) | `#1EACC7` |
| `palette[7]` (white) | `#949CBB` |
| `palette[8]` (bright black) | `#4A5171` |
| `palette[9]` (bright red) | `#FFA3B5` |
| `palette[10]` (bright green) | `#A3CF78` |
| `palette[11]` (bright yellow) | `#EFC98A` |
| `palette[12]` (bright blue) | `#89ADEE` |
| `palette[13]` (bright magenta) | `#BDA3F0` |
| `palette[14]` (bright cyan) | `#3FCDE6` |
| `palette[15]` (bright white) | `#C9D1F0` |
