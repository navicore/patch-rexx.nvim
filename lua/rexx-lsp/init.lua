-- rexx-lsp.nvim
-- Neovim LSP configuration for the REXX programming language

local M = {}

M.setup = function(opts)
  opts = opts or {}

  -- Register .rexx and .rex filetypes
  vim.filetype.add({
    extension = {
      rexx = "rexx",
      rex = "rexx",
    },
  })

  -- Default command - assumes rexx-lsp is in PATH
  local cmd = opts.cmd or { "rexx-lsp" }

  -- Build initialization options for LSP
  local init_options = {
    inlay_hints = opts.inlay_hints or false,
  }

  -- Set up LSP when opening .rexx files
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "rexx",
    callback = function(args)
      vim.lsp.start({
        name = "rexx-lsp",
        cmd = cmd,
        root_dir = vim.fs.dirname(
          vim.fs.find({ ".git", "Cargo.toml", "justfile" }, {
            upward = true,
            path = vim.fs.dirname(args.file),
          })[1]
        ) or vim.fn.getcwd(),
        capabilities = opts.capabilities,
        on_attach = opts.on_attach,
        init_options = init_options,
      })
    end,
  })
end

return M
