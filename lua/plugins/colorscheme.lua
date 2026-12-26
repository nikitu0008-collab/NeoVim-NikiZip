-- Lazily-loaded colorscheme plugins from `config.colorschemes`.
local colorschemes = require("config.colorschemes")

return vim.tbl_map(
  function(item)
    local spec = {
      item.repo,
      lazy = true,
      priority = 1000,
    }

    if item.name then
      spec.name = item.name
    end

    return spec
  end,
  vim.tbl_filter(function(item)
    return not item.configured
  end, colorschemes.items)
)
