--
-- clipboard-osc52.lua
--
-- Linux only (see neovim.nix). Copies through the terminal, so it also works in WSL and over SSH.
-- Many terminals refuse to be read, which would make pasting hang: paste the last yank instead.
-- For text copied outside Neovim, use the terminal's own paste shortcut.
local osc52 = require('vim.ui.clipboard.osc52')

local yanked = {}

local function copy(reg)
  local send = osc52.copy(reg)
  return function(lines, regtype)
    yanked[reg] = { lines, regtype }
    send(lines)
  end
end

local function paste(reg)
  return function()
    return yanked[reg] or { { '' }, 'v' }
  end
end

vim.g.clipboard = {
  name = 'OSC 52 (copy only)',
  copy = { ['+'] = copy('+'), ['*'] = copy('*') },
  paste = { ['+'] = paste('+'), ['*'] = paste('*') },
}
