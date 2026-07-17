---
layout: default
title: Tmux Installation
---

# Tmux

Budamkai ships a tmux theme script under `themes/tmux/budamkai.tmux`.
It styles the status bar, window list, pane borders, popup overlays,
messages, and copy-mode selection.

Requires tmux 2.1+ for 24-bit color support.

## TPM (Tmux Plugin Manager)

Clone the full repository, then register the `themes/tmux/` directory
as a local TPM plugin.

**1. Clone the repository:**

```sh
git clone https://github.com/sskartheekadivi/budamkai.git ~/.config/budamkai
```

**2. Add to `~/.tmux.conf`:**

```tmux
set -g @plugin 'file:~/.config/budamkai/themes/tmux'

# TPM must be the last line
run '~/.tmux/plugins/tpm/tpm'
```

**3. Install inside a running tmux session:**

```
prefix + I
```

TPM looks for a `*.tmux` file in the plugin directory; it finds
`budamkai.tmux` and sources it automatically.

To update, pull the repository and reload:

```sh
git -C ~/.config/budamkai pull
tmux source ~/.tmux.conf
```

## Manual installation

Source the file directly from `~/.tmux.conf`:

```tmux
run-shell ~/.config/budamkai/themes/tmux/budamkai.tmux
```

Or copy it to any location and source from there.

To apply without restarting tmux, run:

```sh
tmux source ~/.tmux.conf
```

## 24-bit color

The theme sets `default-terminal` and `terminal-overrides` for 24-bit
color automatically. If your terminal already configures these, the
`-gq` flag used internally suppresses duplicate-option warnings.

## What is styled

| Element | Color |
|---------|-------|
| Status bar background | `#0D0F14` (bg_subtle) |
| Session name (left) | `#698DDA` blue on bg_subtle |
| Clock / date (right) | `#6B7399` fg_subtle |
| Active window tab | `#698DDA` blue, bold |
| Inactive window tab | `#4A5171` comment |
| Active pane border | `#698DDA` blue |
| Inactive pane border | `#252A3A` border |
| Copy-mode selection | `#698DDA` blue on `#090A0C` |
| Messages | `#E0AF68` yellow, bold |
| Command line | `#1EACC7` cyan |
