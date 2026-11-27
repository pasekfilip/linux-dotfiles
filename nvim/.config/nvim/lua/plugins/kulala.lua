return {
	"mistweaverco/kulala.nvim",
	-- v6+ downloads the closed-source Kulala-Core binary (license token required
	-- since v6.32). v5.3.4 is the last release that is pure Lua + curl.
	tag = "v5.3.4",
	ft = { "http", "rest" },
	opts = {
		-- Scope every kulala keymap to http/rest buffers so the <leader>i prefix
		-- doesn't clash with the global <leader>i task-popup toggle. By default
		-- these 5 have no `ft` and bind globally, turning <leader>i into an
		-- ambiguous prefix everywhere (task toggle then waits for timeoutlen).
		global_keymaps = {
			["Open scratchpad"] = {
				"<leader>ib",
				function()
					require("kulala").scratchpad()
				end,
				ft = { "http", "rest" },
			},
			["Open kulala"] = {
				"<leader>io",
				function()
					require("kulala").open()
				end,
				ft = { "http", "rest" },
			},
			["Send request"] = {
				"<leader>is",
				function()
					require("kulala").run()
				end,
				mode = { "n", "v" },
				ft = { "http", "rest" },
			},
			["Send all requests"] = {
				"<leader>ia",
				function()
					require("kulala").run_all()
				end,
				mode = { "n", "v" },
				ft = { "http", "rest" },
			},
			["Replay the last request"] = {
				"<leader>ir",
				function()
					require("kulala").replay()
				end,
				ft = { "http", "rest" },
			},
		},
		global_keymaps_prefix = "<leader>i",
		kulala_keymaps_prefix = "",
		-- Calm down .http highlighting: only the method, {{variables}} and
		-- comments/titles get color; URLs, params and header values stay plain.
		ui = {
			syntax_hl = {
				["@punctuation.bracket.kulala_http"] = "Number",
				["@variable.kulala_http"] = "Number",
				["@string.special.url.kulala_http"] = "Normal",
				["@string.kulala_http"] = "Normal",
				["@query_param.name.kulala_http"] = "Normal",
				["@query_param.value.kulala_http"] = "Normal",
				["@form_param_name.kulala_http"] = "Normal",
				["@form_param_value.kulala_http"] = "Normal",
			},
		},
	},
}
