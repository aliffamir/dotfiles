local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if vim.fn.has("linux") == 1 then
    local parser_dir = "/usr/lib/x86_64-linux-gnu/nvim"

    if vim.fn.isdirectory(parser_dir) == 1 then
        vim.opt.runtimepath:append(parser_dir)
    end
end

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.fileformats={ "unix", "dos" }
vim.opt.rtp:prepend(lazypath)
vim.diagnostic.config({ virtual_text = true })

require("remap")
require("options" )
require("lazy").setup("plugins")
