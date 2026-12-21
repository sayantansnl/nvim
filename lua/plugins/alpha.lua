return {
	"goolord/alpha-nvim",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		-- Custom greeting
		local message = {
			type = "text",
			val = "Do whatever it takes to win.",
			opts = {
				position = "center",
				hl = "Comment",
			},
		}

		-- Custom header

		dashboard.section.header.val = {
			[[  _____ _   _ _____  __        _____  ____  _     ____     _____        _______ ____   __   _____  _   _   _   _  ___ _____ _   _ ___ _   _  ____ ]],
			[[ |_   _| | | | ____| \ \      / / _ \|  _ \| |   |  _ \   / _ \ \      / / ____/ ___|  \ \ / / _ \| | | | | \ | |/ _ \_   _| | | |_ _| \ | |/ ___|]],
			[[   | | | |_| |  _|    \ \ /\ / / | | | |_) | |   | | | | | | | \ \ /\ / /|  _| \___ \   \ V / | | | | | | |  \| | | | || | | |_| || ||  \| | |  _ ]],
			[[   | | |  _  | |___    \ V  V /| |_| |  _ <| |___| |_| | | |_| |\ V  V / | |___ ___) |   | || |_| | |_| | | |\  | |_| || | |  _  || || |\  | |_| |]],
			[[   |_| |_| |_|_____|    \_/\_/  \___/|_| \_\_____|____/   \___/  \_/\_/  |_____|____/    |_| \___/ \___/  |_| \_|\___/ |_| |_| |_|___|_| \_|\____|]],
		}
		-- Custom footer
		dashboard.section.footer.val = "It will get worse."

		-- Custom layout
		dashboard.config.layout = {
			{ type = "padding", val = 10 },
			dashboard.section.header,
			{ type = "padding", val = 3 },
			message,
			{ type = "padding", val = 2 },
			dashboard.section.buttons,
			{ type = "padding", val = 1 },
			dashboard.section.footer,
		}
		dashboard.section.header.opts.position = "center"
		dashboard.section.buttons.opts.position = "center"
		dashboard.section.footer.opts.position = "center"
		vim.keymap.set("n", "<leader>sl", function()
			require("persistence").load({ last = true })
		end, { desc = "Restore last session" })
		vim.keymap.set("n", "<leader>sd", function()
			require("persistence").stop()
		end, { desc = "Don't save current session" })
		alpha.setup(dashboard.config)
	end,
}
