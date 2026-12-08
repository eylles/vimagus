----------------------------------
-- Automatic vim-plug bootstrap --
----------------------------------
local fs_stat = (vim.uv or vim.loop).fs_stat
local plug_path = vim.fn.stdpath("config") .. "/autoload/plug.vim"

if not fs_stat(plug_path) then
  vim.g.plug_bootstrapping = true
  vim.notify("Downloading vim-plug to manage plugins...", vim.log.levels.INFO)

  vim.fn.mkdir(vim.fn.stdpath('config') .. '/autoload', 'p')

  vim.fn.system({
    "curl",
    "-fLo",
    plug_path,
    "--create-dirs",
    "https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim",
  })

  if vim.v.shell_error == 0 then
    vim.api.nvim_create_autocmd("VimEnter", {
      group = vim.api.nvim_create_augroup("PlugBootstrap", { clear = true }),
      pattern = "*",
      once = true,
      callback = function()
        vim.cmd("PlugInstall --sync")
        vim.g.plug_bootstrapping = false
        vim.cmd("source $MYVIMRC")
      end,
    })
  else
    vim.notify("Failed to download vim-plug.", vim.log.levels.ERROR)
  end
end
