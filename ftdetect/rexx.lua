-- Detect .rexx and .rex files as rexx filetype
vim.filetype.add({
  extension = {
    rexx = "rexx",
    rex = "rexx",
  },
})
