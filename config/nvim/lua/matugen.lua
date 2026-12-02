 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#0d1213',
    base02 = '#151d1d',
    base03 = '#646c6b',
    base04 = '#b0b5b5',
    base05 = '#f2f3f3',
    base06 = '#f2f3f3',
    base07 = '#f2f3f3',
    base08 = '#fd4663',
    base09 = '#8f9aa3',
    base0A = '#8da0a5',
    base0B = '#98b3b2',
    base0C = '#b9c0c5',
    base0D = '#b6c9c8',
    base0E = '#b8c4c7',
    base0F = '#d4dbdd',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f3f3',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#646c6b',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#f2f3f3',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#646c6b',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#98b3b2',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#b0b5b5',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#98b3b2' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#8da0a5' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#8f9aa3' })
  hi('TelescopeSelection',      { fg = '#f2f3f3',          bg = '#151d1d' })
  hi('TelescopeSelectionCaret', { fg = '#98b3b2',             bg = '#151d1d' })
  hi('TelescopeMatching',       { fg = '#98b3b2',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f3f3',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#646c6b',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#f2f3f3',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#98b3b2',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#98b3b2' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f3f3',          bg = '#151d1d' })
  hi('MiniPickPromptCaret', { fg = '#98b3b2',             bg = '#151d1d' })
  hi('MiniPickMatchRanges',       { fg = '#98b3b2',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
