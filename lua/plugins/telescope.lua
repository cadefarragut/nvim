return {
  "nvim-telescope/telescope.nvim",
  version = "*", -- latest release
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim", -- required
    {
      "nvim-telescope/telescope-fzf-native.nvim", -- faster, better sorting
      build = "make",
      cond = function() return vim.fn.executable("make") == 1 end,
    },
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
    { "<leader>/", "<cmd>Telescope live_grep<cr>", desc = "Grep Files" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent Files" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
    { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
    { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
    {
      "<leader>fp",
      function()
        require("telescope.builtin").find_files({
          cwd = require("lazy.core.config").options.root,
        })
      end,
      desc = "Find Plugin File",
    },
	-- Project root (nearest parent folder with .git)
	{
	  "<leader>fg",
	  function()
	    require("telescope.builtin").find_files({
	      cwd = vim.fs.root(0, ".git") or vim.fn.getcwd(),
	    })
	  end,
	  desc = "Find Files (Project Root)",
	},

	-- Home directory
	{ "<leader>f~", "<cmd>Telescope find_files cwd=~<cr>", desc = "Find Files (Home)" },
  },
  opts = {
    defaults = {
      mappings = {
        i = {
          ["<C-j>"] = "move_selection_next",
          ["<C-k>"] = "move_selection_previous",
        },
      },
    },
  },
  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    pcall(telescope.load_extension, "fzf")
  end,
}
