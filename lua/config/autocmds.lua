-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
local function notify_osc(title, message)
  local payload
  if os.getenv("TMUX") then
    payload = string.format("\027Ptmux;\027\027]777;notify;%s;%s\a\027\\", title, message)
  else
    payload = string.format("\027]777;notify;%s;%s\a", title, message)
  end
  vim.fn.chansend(vim.v.stderr, payload)
end

_G.NotifyOSC = notify_osc

vim.api.nvim_create_user_command("NotifyOSC", function(opts)
  local args = opts.fargs
  local title = args[1] or "Neovim"
  local msg = table.concat(args, " ", 2)
  if msg == "" then
    msg = "Done"
  end
  notify_osc(title, msg)
end, { nargs = "*" })
