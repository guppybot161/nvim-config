require("keymaps.core")
require("keymaps.plugins")

-- Per-machine overrides: create lua/keymaps/local.lua locally (gitignored)
pcall(require, "keymaps.local")
