return {
	{
		"saghen/blink.cmp",
		lazy = true,
		event = {
			"BufReadPre",
			"BufNewFile",
			"CmdlineEnter",
		},
		-- Optional: provides snippets for the snippet source
		dependencies = {
			"rafamadriz/friendly-snippets",
			{ "L3MON4D3/LuaSnip", version = "v2.*" },
		},
		version = "1.*",
		-- build = "cargo build --release",
		---@module 'blink.cmp'
		opts = {
			fuzzy = {
				implementation = "prefer_rust_with_warning",
				frecency = {
					enabled = true,
				},
				use_proximity = true,
				sorts = {
					"exact",
					"score",
					"sort_text",
				},
				prebuilt_binaries = {
					download = true,
					force_version = nil,
					-- force_version = "v1.6.0",
				},
			},
			keymap = {
				preset = "default",

				-- Explicitly disable Tab and Shift-Tab
				["<Tab>"] = {}, -- Stop weird teleportation behavior
				["<S-Tab>"] = {}, -- When pressing tab in insert mode

				["<C-y>"] = { "select_and_accept" },

				["<C-k>"] = { "select_prev", "fallback" },
				["<C-j>"] = { "select_next", "fallback" },

				["<C-u>"] = { "scroll_documentation_up", "fallback" },
				["<C-d>"] = { "scroll_documentation_down", "fallback" },

				["<C-n>"] = { "snippet_forward", "fallback" },
				["<C-p>"] = { "snippet_backward", "fallback" },
			},

			appearance = {
				use_nvim_cmp_as_default = false,
				nerd_font_variant = "mono",
			},
			snippets = { preset = "luasnip" },
			sources = {
				default = { "lsp", "snippets", "path", "buffer" },
				per_filetype = {
					sql = { "snippets", "dadbod", "buffer" },
				},

				providers = {
					lsp = {
						name = "lsp",
						enabled = true,
						module = "blink.cmp.sources.lsp",
						score_offset = 90, -- the higher the number, the higher the priority
					},
					path = {
						name = "Path",
						module = "blink.cmp.sources.path",
						score_offset = 40,
						opts = {
							trailing_slash = false,
							label_trailing_slash = true,
							get_cwd = function(context)
								return vim.fn.expand(("#%d:p:h"):format(context.bufnr))
							end,
							show_hidden_files_by_default = true,
						},
					},
					buffer = {
						name = "Buffer",
						module = "blink.cmp.sources.buffer",
						score_offset = 45,
					},
					snippets = {
						name = "snippets",
						module = "blink.cmp.sources.snippets",
						enabled = true,
						max_items = 8,
						min_keyword_length = 2,
						score_offset = 95,
					},
					dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
				},
			},

			completion = {
				keyword = { range = "prefix" },
				menu = {
					auto_show = true,
					max_height = 20,
					border = "rounded",
					draw = {
						gap = 2,
						columns = { { "label", "label_description", gap = 2 }, { "kind_icon", "source_name", gap = 2 } },
						components = {
							-- customize the drawing of kind icons
							kind_icon = {
								text = function(ctx)
									-- default kind icon
									local icon = ctx.kind_icon
									-- if LSP source, check for color derived from documentation
									if ctx.item.source_name == "LSP" then
										local color_item = require("nvim-highlight-colors").format(ctx.item.documentation, { kind = ctx.kind })
										if color_item and color_item.abbr ~= "" then
											icon = color_item.abbr
										end
									end
									return icon .. ctx.icon_gap
								end,
								highlight = function(ctx)
									-- default highlight group
									local highlight = "BlinkCmpKind" .. ctx.kind
									-- if LSP source, check for color derived from documentation
									if ctx.item.source_name == "LSP" then
										local color_item = require("nvim-highlight-colors").format(ctx.item.documentation, { kind = ctx.kind })
										if color_item and color_item.abbr_hl_group then
											highlight = color_item.abbr_hl_group
										end
									end
									return highlight
								end,
							},
						},
					},
				},
				ghost_text = { enabled = true },
				documentation = { auto_show = true, window = { border = "rounded" } },
			},

			signature = {
				enabled = true,
				window = {
					show_documentation = true,
				},
			},

			cmdline = {
				enabled = true,
				completion = {
					menu = {
						auto_show = true,
					},
				},
				keymap = { preset = "inherit" },
			},
		},
		opts_extend = { "sources.default" },
	},
	{
		--I can add friendly snippets directly into blink. That is a bit hard, so Luasnip can add them more easily as below
		"L3MON4D3/LuaSnip",
		lazy = true,
		event = {
			"BufReadPre",
			"BufNewFile",
		},
		version = "v2.*",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},
		config = function()
			require("luasnip.loaders.from_vscode").lazy_load()

			-- Extend JavaScript files to also use Angular snippets
			require("luasnip").filetype_extend("jsonc", { "angular" })

			-- You might also want to extend TypeScript files
			require("luasnip").filetype_extend("typescript", { "angular" })

			-- And HTML files for Angular templates
			require("luasnip").filetype_extend("html", { "angular" })
			require("config.snippets").load()
		end,
	},
}
