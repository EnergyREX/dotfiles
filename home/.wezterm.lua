local wezterm = require 'wezterm';

return {
  keys = {
    -- Ctrl+C para copiar
    {key="c", mods="CTRL", action=wezterm.action{CopyTo="Clipboard"}},

    -- Ctrl+V para pegar
    {key="v", mods="CTRL", action=wezterm.action{PasteFrom="Clipboard"}},
  },
}
