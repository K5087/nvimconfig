return {
	"K5087/zephyr-nvim",
	lazy = false,
	priority = 1000,
	config = function()
		-- handle color first
		local color = require("zephyr.base_color")

		local zephyr = require("zephyr")
		local syntax = require("zephyr.vim.syntax")

		syntax.Normal.bg = color.none
		syntax.StatusLine.bg = color.none
		-- syntax.StatusLineNC.bg = color.none
		syntax.WinBar.bg = color.none
		-- syntax.WinBarNC.bg = color.none

		zephyr:color_scheme()

		-- enable plugin highlight group
		zephyr.set_hl("zephyr.plugin.dashboard")
		vim.schedule(function()
			zephyr.set_hl("zephyr.plugin.tree-sitter")
			zephyr.set_hl("zephyr.plugin.aerial")
			zephyr.set_hl("zephyr.plugin.telescope")
		end)
	end,
}
