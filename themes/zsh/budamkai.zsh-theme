# budamkai Oh My Zsh theme
#
# Requires zsh 5.7+ (for hex color support in %F{}).
# Requires Oh My Zsh git plugin for git_prompt_info() and git_prompt_status().
#
# Prompt layout:
#   ┌─[ user @ host ]──[ ~/path ]──[ branch ±status ]
#   └─❯
#
# Colors map to the budamkai palette.

# ---------------------------------------------------------------------------
# Palette (hex notation, requires zsh 5.7+ / terminal with truecolor)
# ---------------------------------------------------------------------------
_BDK_BG="#090A0C"
_BDK_FG="#949CBB"
_BDK_COMMENT="#4A5171"
_BDK_RED="#F7768E"
_BDK_GREEN="#86B558"
_BDK_YELLOW="#E0AF68"
_BDK_BLUE="#698DDA"
_BDK_MAGENTA="#A381E3"
_BDK_CYAN="#1EACC7"
_BDK_ORANGE="#E0854E"

# ---------------------------------------------------------------------------
# Git prompt configuration (read by OMZ git plugin)
# ---------------------------------------------------------------------------
ZSH_THEME_GIT_PROMPT_PREFIX="%F{${_BDK_MAGENTA}}("
ZSH_THEME_GIT_PROMPT_SUFFIX="%F{${_BDK_MAGENTA}})%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%F{${_BDK_ORANGE}}±"
ZSH_THEME_GIT_PROMPT_CLEAN="%F{${_BDK_GREEN}}✓"

# Detailed git status symbols (used by git_prompt_status if available)
ZSH_THEME_GIT_PROMPT_ADDED="%F{${_BDK_GREEN}}+"
ZSH_THEME_GIT_PROMPT_MODIFIED="%F{${_BDK_YELLOW}}~"
ZSH_THEME_GIT_PROMPT_DELETED="%F{${_BDK_RED}}-"
ZSH_THEME_GIT_PROMPT_RENAMED="%F{${_BDK_CYAN}}→"
ZSH_THEME_GIT_PROMPT_UNMERGED="%F{${_BDK_RED}}!"
ZSH_THEME_GIT_PROMPT_UNTRACKED="%F{${_BDK_COMMENT}}?"
ZSH_THEME_GIT_PROMPT_STASHED="%F{${_BDK_BLUE}}⚑"
ZSH_THEME_GIT_PROMPT_AHEAD="%F{${_BDK_CYAN}}↑"
ZSH_THEME_GIT_PROMPT_BEHIND="%F{${_BDK_ORANGE}}↓"
ZSH_THEME_GIT_PROMPT_DIVERGED="%F{${_BDK_RED}}⇕"

# ---------------------------------------------------------------------------
# Helper: current directory, shortened to 3 trailing path segments
# ---------------------------------------------------------------------------
_bdk_cwd() {
    local segments=3
    local p="${PWD/#$HOME/~}"
    local count="${p//[^\/]}"
    if (( ${#count} > segments )); then
        p="…/$(echo "$p" | rev | cut -d/ -f1-${segments} | rev)"
    fi
    echo "$p"
}

# ---------------------------------------------------------------------------
# Prompt
# ---------------------------------------------------------------------------
_bdk_build_prompt() {
    local nl=$'\n'

    # ── line 1 ──────────────────────────────────────────────────────────────
    local user_part="%F{${_BDK_GREEN}}%n%f"
    local at_part="%F{${_BDK_COMMENT}}@%f"
    local host_part="%F{${_BDK_BLUE}}%m%f"
    local bracket_l="%F{${_BDK_COMMENT}}┌─[%f"
    local bracket_r="%F{${_BDK_COMMENT}}]%f"
    local sep="%F{${_BDK_COMMENT}}──%f"
    local path_l="%F{${_BDK_COMMENT}}[%f"
    local path_v="%F{${_BDK_YELLOW}}\$(_bdk_cwd)%f"
    local path_r="%F{${_BDK_COMMENT}}]%f"
    local git_part="\$(git_prompt_info)"

    local line1="${bracket_l}${user_part}${at_part}${host_part}${bracket_r}"
    line1+="${sep}${path_l}${path_v}${path_r}"
    line1+="${sep}${git_part}"

    # ── line 2: prompt character, green on success / red on failure ──────────
    local prompt_char="%(?:%F{${_BDK_CYAN}}:%F{${_BDK_RED}})❯%f "
    local line2="%F{${_BDK_COMMENT}}└─%f${prompt_char}"

    echo "${line1}${nl}${line2}"
}

PROMPT='$(_bdk_build_prompt)'
RPROMPT=''

# ---------------------------------------------------------------------------
# Virtualenv indicator (shown in RPROMPT when active)
# ---------------------------------------------------------------------------
if [[ -n "$VIRTUAL_ENV" ]]; then
    RPROMPT="%F{${_BDK_BLUE}}(${VIRTUAL_ENV:t})%f"
fi

# Update RPROMPT dynamically for virtualenv
_bdk_rprompt() {
    if [[ -n "$VIRTUAL_ENV" ]]; then
        RPROMPT="%F{${_BDK_BLUE}}(${VIRTUAL_ENV:t})%f"
    else
        RPROMPT=''
    fi
}

add-zsh-hook precmd _bdk_rprompt
