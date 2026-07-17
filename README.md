# budamkai

Carefully chosen. Stubbornly unchanged.

> A dark pastel color scheme for terminals and editors. Soft jewel tones against a near-black canvas — built for the sessions that run long and the reviews that run longer. No neon. No performance. Just color that stays out of the way.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

---

## Table of Contents

- [About](#about)
- [Palette](#palette)
- [Supported Tools](#supported-tools)
- [Contributing](#contributing)
- [License](#license)

## About

Your editor doesn't need to look like a rave. It also doesn't need to look like a spreadsheet. Budamkai lives somewhere in between — muted jewel tones that are distinct enough to be useful but quiet enough that you stop noticing them after five minutes. That's kind of the whole point.

The colors run on a near-black background dark enough to disappear on OLED. Bright variants are mathematically derived — same formula across every tool — so the palette stays coherent whether you're in a terminal, an editor, or a tmux status bar.

Each tool ships as a standalone, independently installable theme. Install what you actually use.

## Palette

### Base

| Role | Hex |
|------|-----|
| Background | `#090A0C` |
| Foreground | `#949CBB` |
| Comments | `#4A5171` |
| Selection | `#15171C` |
| Orange | `#E0854E` |
| Cursor | `#698DDA` |

### ANSI

| # | Role | Normal | Bright |
|---|------|--------|--------|
| 0 | Black | `#090A0C` | `#4A5171` |
| 1 | Red | `#F7768E` | `#FFA3B5` |
| 2 | Green | `#86B558` | `#A3CF78` |
| 3 | Yellow | `#E0AF68` | `#EFC98A` |
| 4 | Blue | `#698DDA` | `#89ADEE` |
| 5 | Magenta | `#A381E3` | `#BDA3F0` |
| 6 | Cyan | `#1EACC7` | `#3FCDE6` |
| 7 | White | `#949CBB` | `#C9D1F0` |

## Supported Tools

Pick what you need. Clone once, install from there.

```sh
git clone https://github.com/sskartheekadivi/budamkai.git
```

Full docs at [sskartheekadivi.com/budamkai](https://sskartheekadivi.com/budamkai).

| Tool | Source | Package Manager |
|------|--------|-----------------|
| [Neovim](docs/installation/neovim.md) | `themes/neovim/` | lazy.nvim |
| [Tmux](docs/installation/tmux.md) | `themes/tmux/` | TPM |
| [Oh My Zsh](docs/installation/zsh.md) | `themes/zsh/` | manual |
| [Ptyxis](docs/installation/ptyxis.md) | `themes/ptyxis/` | manual |
| [GNOME Terminal](docs/installation/gnome-terminal.md) | `themes/gnome-terminal/` | script |

## Contributing

Ports to new tools, script fixes, documentation improvements — all welcome. Open an issue or pull request on [GitHub](https://github.com/sskartheekadivi/budamkai).

**On the palette:** The colors are a deliberate personal choice, not a starting point for negotiation. PRs that change the core palette will likely be declined. If they don't work for you, forks exist for exactly this reason.

Everything else is fair game.

## License

MIT. See [LICENSE](LICENSE).
