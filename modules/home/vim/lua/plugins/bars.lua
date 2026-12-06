local palette = require("config.palette")

return {
	{
		"akinsho/bufferline.nvim",
		opts = {
			options = {
				tab_size = 1,
				separator_style = { "", "" },
				indicator = { style = "none" },
				show_buffer_close_icons = false,
				buffer_close_icon = "",
				modified_icon = "",
				show_buffer_icons = false,
				show_close_icon = false,
				diagnostics = false,
			},
			highlights = {
				fill = { bg = palette.black },
				background = { fg = palette.white, bg = palette.dark_blue },
				buffer_selected = { fg = palette.white, bg = palette.light_blue, bold = false, italic = false },
				buffer_visible = { fg = palette.white, bg = palette.dark_blue, bold = false, italic = false },
				duplicate = { fg = palette.white, bg = palette.dark_blue, bold = false, italic = false },
				duplicate_visible = { fg = palette.white, bg = palette.dark_blue, bold = false, italic = false },
				duplicate_selected = { fg = palette.white, bg = palette.light_blue, bold = false, italic = false },
				indicator_selected = { bg = palette.light_blue },
				indicator_visible = { bg = palette.dark_blue },
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = function(_, opts)
			local sections = {
				a = { fg = palette.white, bg = palette.light_blue },
				b = { fg = palette.white, bg = palette.dark_blue },
				c = { fg = palette.white, bg = palette.black },
				y = { fg = palette.white, bg = palette.dark_blue },
				z = { fg = palette.white, bg = palette.light_blue },
			}
			opts.options = vim.tbl_extend("force", opts.options, {
				theme = {
					normal = sections,
					inactive = { c = { fg = palette.foreground_gray, bg = palette.black } },
				},
				icons_enabled = false,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			})

			local symbols = require("trouble").statusline({
				mode = "symbols",
				groups = {},
				title = false,
				filter = { range = true },
				format = "{symbol.name}",
			})
			opts.sections = {
				lualine_a = { "mode" },
				lualine_b = {
					{ "filename", path = 1, shorting_target = 0, separator = "" },
					{
						function()
							-- Let Lualine color the entire segment, including its padding.
							local symbol = (symbols.get() or ""):gsub("%%#[^#]*#", ""):gsub("%%%*", "")
							symbol = vim.trim(symbol)
							return symbol ~= "" and (" " .. symbol) or ""
						end,
						padding = { left = 0, right = 1 },
						separator = "",
						cond = function()
							return vim.b.trouble_lualine ~= false and symbols.has()
						end,
					},
				},
				lualine_c = {},
				lualine_x = {},
				lualine_y = {
					{
						function()
							return require("noice").api.status.command.get()
						end,
						cond = function()
							return package.loaded.noice ~= nil and require("noice").api.status.command.has()
						end,
					},
				},
				lualine_z = {
					{ "progress", separator = " ", padding = { left = 1, right = 0 } },
					{ "location", padding = { left = 0, right = 1 } },
				},
			}
		end,
	},
}
