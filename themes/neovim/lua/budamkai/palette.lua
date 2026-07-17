-- budamkai palette
-- Bright variants derived by raising HSL lightness ~12 points from each base hue.
-- UI surface colors derived by mixing the bg hue (#090A0C, 220° 15% 5%) with
-- each accent at low opacity, keeping WCAG AA contrast against fg (#949CBB).

local M = {}

M.colors = {
  -- Base surfaces
  bg          = "#090A0C",
  bg_subtle   = "#0D0F14",  -- bg L+3:  cursorline, statusline, pmenu
  bg_raised   = "#13161E",  -- bg L+6:  float borders, sidebars
  selection   = "#15171C",  -- given cursor/selection color
  visual      = "#1A1D27",  -- selection L+5: visual mode highlight
  border      = "#252A3A",  -- comment L-12: separator lines
  line_nr     = "#252A3A",  -- same as border

  -- Text
  fg          = "#949CBB",
  fg_subtle   = "#6B7399",  -- fg L-12: inactive items
  comment     = "#4A5171",

  -- Normal ANSI colors (0-7)
  black       = "#090A0C",
  red         = "#F7768E",
  green       = "#86B558",
  yellow      = "#E0AF68",
  blue        = "#698DDA",
  magenta     = "#A381E3",
  cyan        = "#1EACC7",
  white       = "#949CBB",

  -- Bright ANSI colors (8-15)
  -- Each raised ~12 points in HSL lightness, saturation nudged +3
  bright_black   = "#4A5171",  -- comment reused as bright black
  bright_red     = "#FFA3B5",  -- #F7768E hsl(350,87,72) -> hsl(350,90,84)
  bright_green   = "#A3CF78",  -- #86B558 hsl(87,37,52)  -> hsl(87,40,64)
  bright_yellow  = "#EFC98A",  -- #E0AF68 hsl(37,68,64)  -> hsl(37,72,74)
  bright_blue    = "#89ADEE",  -- #698DDA hsl(222,60,63) -> hsl(222,65,74)
  bright_magenta = "#BDA3F0",  -- #A381E3 hsl(265,65,70) -> hsl(265,70,80)
  bright_cyan    = "#3FCDE6",  -- #1EACC7 hsl(193,73,45) -> hsl(193,77,57)
  bright_white   = "#C9D1F0",  -- #949CBB hsl(228,18,64) -> hsl(228,21,75)

  -- Extended semantic aliases
  orange      = "#E0854E",
  bright_orange = "#F4A876",  -- orange hsl(21,71,59) -> hsl(21,75,71)
  cursor      = "#698DDA",    -- blue cursor on dark bg: WCAG AA passes

  -- Diff surfaces (bg blended with accent at ~20% opacity)
  diff_add    = "#0C1209",   -- bg + green
  diff_change = "#0C0E17",   -- bg + blue
  diff_delete = "#160B0E",   -- bg + red
  diff_text   = "#131828",   -- diff_change + blue at higher opacity

  -- Diagnostic
  error   = "#F7768E",
  warning = "#E0AF68",
  info    = "#698DDA",
  hint    = "#1EACC7",
  ok      = "#86B558",
}

return M
