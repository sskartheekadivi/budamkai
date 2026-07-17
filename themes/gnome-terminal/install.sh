#!/usr/bin/env bash
# budamkai GNOME Terminal color scheme installer
# Creates a new GNOME Terminal profile via dconf.
#
# Usage:
#   bash install.sh
#
# Requirements: dconf-cli, uuidgen (util-linux or uuid-runtime)
# Tested against GNOME Terminal 3.46+ (dconf schema version 3.x)

set -euo pipefail

# ---------------------------------------------------------------------------
# Palette
# ---------------------------------------------------------------------------
THEME_NAME="Budamkai"

BG="#090A0C"
FG="#949CBB"
CURSOR="#698DDA"
BOLD_COLOR="#C9D1F0"   # bright white — same weight as fg, slightly lighter

# 16-color ANSI palette (indices 0-15)
COLOR_00="#090A0C"   # black
COLOR_01="#F7768E"   # red
COLOR_02="#86B558"   # green
COLOR_03="#E0AF68"   # yellow
COLOR_04="#698DDA"   # blue
COLOR_05="#A381E3"   # magenta
COLOR_06="#1EACC7"   # cyan
COLOR_07="#949CBB"   # white
COLOR_08="#4A5171"   # bright black
COLOR_09="#FFA3B5"   # bright red
COLOR_10="#A3CF78"   # bright green
COLOR_11="#EFC98A"   # bright yellow
COLOR_12="#89ADEE"   # bright blue
COLOR_13="#BDA3F0"   # bright magenta
COLOR_14="#3FCDE6"   # bright cyan
COLOR_15="#C9D1F0"   # bright white

# ---------------------------------------------------------------------------
# Dependency check
# ---------------------------------------------------------------------------
for cmd in dconf uuidgen; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "error: '$cmd' not found. Install dconf-cli and uuid-runtime (or util-linux)." >&2
        exit 1
    fi
done

# ---------------------------------------------------------------------------
# dconf path helpers
# ---------------------------------------------------------------------------
DCONF_ROOT="/org/gnome/terminal/legacy/profiles:"
DCONF_LIST_KEY="/org/gnome/terminal/legacy/profiles:/list"

# ---------------------------------------------------------------------------
# Generate profile UUID and dconf path
# ---------------------------------------------------------------------------
PROFILE_UUID="$(uuidgen)"
PROFILE_PATH="${DCONF_ROOT}/:${PROFILE_UUID}/"

echo "Installing ${THEME_NAME} as profile ${PROFILE_UUID} ..."

# ---------------------------------------------------------------------------
# Build GVariant palette string
# ---------------------------------------------------------------------------
PALETTE="['${COLOR_00}', '${COLOR_01}', '${COLOR_02}', '${COLOR_03}', \
'${COLOR_04}', '${COLOR_05}', '${COLOR_06}', '${COLOR_07}', \
'${COLOR_08}', '${COLOR_09}', '${COLOR_10}', '${COLOR_11}', \
'${COLOR_12}', '${COLOR_13}', '${COLOR_14}', '${COLOR_15}']"

# ---------------------------------------------------------------------------
# Write profile keys
# ---------------------------------------------------------------------------
dconf write "${PROFILE_PATH}visible-name"          "'${THEME_NAME}'"
dconf write "${PROFILE_PATH}background-color"      "'${BG}'"
dconf write "${PROFILE_PATH}foreground-color"      "'${FG}'"
dconf write "${PROFILE_PATH}cursor-color"          "'${CURSOR}'"
dconf write "${PROFILE_PATH}bold-color"            "'${BOLD_COLOR}'"
dconf write "${PROFILE_PATH}palette"               "${PALETTE}"
dconf write "${PROFILE_PATH}use-theme-colors"      "false"
dconf write "${PROFILE_PATH}use-theme-background"  "false"
dconf write "${PROFILE_PATH}use-theme-transparency" "false"
dconf write "${PROFILE_PATH}bold-color-same-as-fg" "false"
dconf write "${PROFILE_PATH}cursor-blink-mode"     "'system'"
dconf write "${PROFILE_PATH}cursor-shape"          "'block'"

# ---------------------------------------------------------------------------
# Register the new profile in the profiles list
# ---------------------------------------------------------------------------
EXISTING_LIST="$(dconf read "${DCONF_LIST_KEY}" 2>/dev/null || echo "")"

if [[ -z "${EXISTING_LIST}" || "${EXISTING_LIST}" == "@as []" ]]; then
    NEW_LIST="['${PROFILE_UUID}']"
else
    # Strip surrounding brackets and append the new UUID
    INNER="${EXISTING_LIST//[\[\]]/}"
    NEW_LIST="[${INNER}, '${PROFILE_UUID}']"
fi

dconf write "${DCONF_LIST_KEY}" "${NEW_LIST}"

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
echo ""
echo "Profile '${THEME_NAME}' installed successfully."
echo ""
echo "To apply:"
echo "  1. Open GNOME Terminal → Edit → Preferences → Profiles"
echo "  2. Select '${THEME_NAME}' and click 'Set as default'"
echo ""
echo "To set as default from the command line:"
echo "  dconf write /org/gnome/terminal/legacy/profiles:/default \"'${PROFILE_UUID}'\""
