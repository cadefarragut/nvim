return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- doesn't support lazy-loading
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "c", "cpp", "python",
      "asm", "nasm",
      "make", "cmake",
      "bash", "lua", "vim", "vimdoc",
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        -- Turn on highlighting if a parser exists for this filetype
        if pcall(vim.treesitter.start, args.buf) then
          -- Experimental: delete this line if indenting acts up
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
