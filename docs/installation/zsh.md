---
layout: default
title: Oh My Zsh Installation
---

# Oh My Zsh

Budamkai ships a zsh theme under `themes/zsh/budamkai.zsh-theme`.

**Requirements:**

- zsh 5.7+ (for hex color sequences in `%F{#RRGGBB}`)
- Oh My Zsh with the `git` plugin enabled
- A terminal with 24-bit (truecolor) support

## Installation

**1. Clone the repository:**

```sh
git clone https://github.com/sskartheekadivi/budamkai.git ~/.config/budamkai
```

**2. Symlink the theme file into Oh My Zsh's custom themes directory:**

```sh
ln -s ~/.config/budamkai/themes/zsh/budamkai.zsh-theme \
      "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/budamkai.zsh-theme"
```

**3. Set the theme in `~/.zshrc`:**

```sh
ZSH_THEME="budamkai"
```

Make sure the `git` plugin is in your plugins list:

```sh
plugins=(git)
```

**4. Reload your shell:**

```sh
source ~/.zshrc
```

## Manual installation (without Oh My Zsh)

Copy the theme file and source it from your `~/.zshrc`:

```sh
cp ~/.config/budamkai/themes/zsh/budamkai.zsh-theme ~/.budamkai.zsh-theme
```

Add to `~/.zshrc`:

```sh
source ~/.budamkai.zsh-theme
```

The theme uses Oh My Zsh's `git_prompt_info` function. Without OMZ, you
will need to define that function yourself or replace it with your own git
status logic.

## Prompt layout

```
┌─[ user @ host ]──[ ~/path ]──[ (branch±) ]
└─❯
```

| Segment | Color |
|---------|-------|
| `user` | `#86B558` green |
| `host` | `#698DDA` blue |
| path | `#E0AF68` yellow |
| git branch | `#A381E3` magenta |
| git clean `✓` | `#86B558` green |
| git dirty `±` | `#E0854E` orange |
| `❯` (success) | `#1EACC7` cyan |
| `❯` (error) | `#F7768E` red |
| virtualenv (RPROMPT) | `#698DDA` blue |

## Git status symbols

| Symbol | Meaning |
|--------|---------|
| `+` | staged additions |
| `~` | modifications |
| `-` | deletions |
| `→` | renames |
| `!` | unmerged |
| `?` | untracked |
| `⚑` | stashed |
| `↑` | ahead of remote |
| `↓` | behind remote |
| `⇕` | diverged |
