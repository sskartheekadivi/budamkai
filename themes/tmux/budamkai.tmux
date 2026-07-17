#!/usr/bin/env bash
# budamkai tmux theme
# Source this file or install via TPM (see README / docs/installation/tmux.md).
# Requires tmux 2.1+ for 24-bit color support.

# ---------------------------------------------------------------------------
# Palette
# ---------------------------------------------------------------------------
BG="#090A0C"
BG_SUBTLE="#0D0F14"
FG="#949CBB"
FG_SUBTLE="#6B7399"
COMMENT="#4A5171"
BORDER="#252A3A"
RED="#F7768E"
GREEN="#86B558"
YELLOW="#E0AF68"
BLUE="#698DDA"
MAGENTA="#A381E3"
CYAN="#1EACC7"
ORANGE="#E0854E"

TMUX_BIN="${TMUX_BIN:-tmux}"

set_opt() {
    $TMUX_BIN set-option -gq "$@"
}

set_window_opt() {
    $TMUX_BIN set-window-option -gq "$@"
}

# ---------------------------------------------------------------------------
# 24-bit color
# ---------------------------------------------------------------------------
set_opt default-terminal   "tmux-256color"
set_opt terminal-overrides ",*:Tc"

# ---------------------------------------------------------------------------
# Status bar globals
# ---------------------------------------------------------------------------
set_opt status                "on"
set_opt status-interval       5
set_opt status-position       bottom
set_opt status-justify        left
set_opt status-style          "fg=${FG},bg=${BG_SUBTLE}"

# ---------------------------------------------------------------------------
# Status left: session name
# ---------------------------------------------------------------------------
set_opt status-left-length    30
set_opt status-left \
    "#[fg=${BG},bg=${BLUE},bold] #S #[fg=${BLUE},bg=${BG_SUBTLE},nobold]"

# ---------------------------------------------------------------------------
# Status right: git branch (if tmux-gitbar / #(git) available), time, date
# ---------------------------------------------------------------------------
set_opt status-right-length   80
set_opt status-right \
    "#[fg=${COMMENT}]  #[fg=${FG_SUBTLE}]%H:%M  #[fg=${COMMENT}]%d %b %Y #[fg=${BLUE},bg=${BG_SUBTLE}]"

# ---------------------------------------------------------------------------
# Window list
# ---------------------------------------------------------------------------
set_window_opt window-status-style           "fg=${COMMENT},bg=${BG_SUBTLE},nobold"
set_window_opt window-status-format          " #I #W "
set_window_opt window-status-current-style   "fg=${BLUE},bg=${BG},bold"
set_window_opt window-status-current-format  " #I #W "
set_window_opt window-status-activity-style  "fg=${YELLOW},bg=${BG_SUBTLE}"
set_window_opt window-status-bell-style      "fg=${RED},bg=${BG_SUBTLE},bold"
set_window_opt window-status-separator       ""

# ---------------------------------------------------------------------------
# Pane borders
# ---------------------------------------------------------------------------
set_opt pane-border-style        "fg=${BORDER}"
set_opt pane-active-border-style "fg=${BLUE}"

# ---------------------------------------------------------------------------
# Popup / overlay
# ---------------------------------------------------------------------------
set_opt popup-border-style  "fg=${BORDER},bg=${BG_SUBTLE}"
set_opt popup-style         "fg=${FG},bg=${BG_SUBTLE}"

# ---------------------------------------------------------------------------
# Message / command line
# ---------------------------------------------------------------------------
set_opt message-style        "fg=${YELLOW},bg=${BG_SUBTLE},bold"
set_opt message-command-style "fg=${CYAN},bg=${BG_SUBTLE}"

# ---------------------------------------------------------------------------
# Copy mode / selection
# ---------------------------------------------------------------------------
set_window_opt mode-style "fg=${BG},bg=${BLUE}"

# ---------------------------------------------------------------------------
# Clock
# ---------------------------------------------------------------------------
set_window_opt clock-mode-colour "${BLUE}"
set_window_opt clock-mode-style  24

# ---------------------------------------------------------------------------
# Misc
# ---------------------------------------------------------------------------
set_opt display-panes-colour        "${COMMENT}"
set_opt display-panes-active-colour "${BLUE}"
