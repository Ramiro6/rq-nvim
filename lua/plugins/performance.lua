return {
  -- Optimizar blink.cmp para monorepos
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        trigger = {
          show_on_insert_on_trigger_character = false, -- Reduce triggers automáticos
        },
        list = {
          max_items = 50, -- Limitar items mostrados
        },
      },
      sources = {
        providers = {
          lsp = {
            timeout_ms = 500, -- Timeout más corto para LSP
          },
        },
      },
    },
  },

  -- Optimizar LSP para monorepos
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Usar vtsls en lugar de tsserver para mejor rendimiento
        vtsls = {
          settings = {
            typescript = {
              preferences = {
                includePackageJsonAutoImports = "off", -- Desactivar auto-imports de package.json
              },
              suggest = {
                completeFunctionCalls = false, -- Reduce carga de completado
              },
            },
          },
        },
      },
    },
  },

  -- Optimizar Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      highlight = {
        disable = function(lang, buf)
          local max_filesize = 100 * 1024 -- 100 KB
          local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
          if ok and stats and stats.size > max_filesize then
            return true
          end
        end,
      },
    },
  },
}