-- budamkai theme for lualine
-- Usage: require("lualine").setup({ options = { theme = require("budamkai.lualine") } })

local c = require("budamkai.palette").colors

local budamkai = {}

budamkai.normal = {
  a = { fg = c.bg,         bg = c.blue,    gui = "bold" },
  b = { fg = c.fg,         bg = c.bg_raised },
  c = { fg = c.fg_subtle,  bg = c.bg_subtle },
}
budamkai.insert = {
  a = { fg = c.bg,  bg = c.green,   gui = "bold" },
  b = { fg = c.fg,  bg = c.bg_raised },
  c = { fg = c.fg_subtle, bg = c.bg_subtle },
}
budamkai.visual = {
  a = { fg = c.bg,  bg = c.magenta, gui = "bold" },
  b = { fg = c.fg,  bg = c.bg_raised },
  c = { fg = c.fg_subtle, bg = c.bg_subtle },
}
budamkai.replace = {
  a = { fg = c.bg,  bg = c.red,     gui = "bold" },
  b = { fg = c.fg,  bg = c.bg_raised },
  c = { fg = c.fg_subtle, bg = c.bg_subtle },
}
budamkai.command = {
  a = { fg = c.bg,  bg = c.orange,  gui = "bold" },
  b = { fg = c.fg,  bg = c.bg_raised },
  c = { fg = c.fg_subtle, bg = c.bg_subtle },
}
budamkai.terminal = {
  a = { fg = c.bg,  bg = c.cyan,    gui = "bold" },
  b = { fg = c.fg,  bg = c.bg_raised },
  c = { fg = c.fg_subtle, bg = c.bg_subtle },
}
budamkai.inactive = {
  a = { fg = c.fg_subtle, bg = c.bg_subtle },
  b = { fg = c.fg_subtle, bg = c.bg_subtle },
  c = { fg = c.fg_subtle, bg = c.bg_subtle },
}

return budamkai
