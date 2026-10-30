return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Use the system ols (pacman) so it matches the installed odin compiler.
        -- The Arch package ships no `builtin/` folder; a copy matching the ols
        -- version lives in ~/.local/share/ols/builtin.
        ols = {
          mason = false,
          cmd = { "/usr/bin/ols" },
          cmd_env = { OLS_BUILTIN_FOLDER = vim.fn.expand("~/.local/share/ols/builtin") },
        },
      },
    },
  },
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      sources = {
        providers = {
          lsp = {
            override = {
              -- ols answers an empty implicit selector followed by a comma
              -- (`f(A[.], b)`) with an empty list marked complete, so blink never
              -- asks again while you type `.Gr`. Mark empty odin responses
              -- incomplete to force a refetch on the next keystroke. blink's LSP
              -- source also caches each client's raw response, so flag that too.
              get_completions = function(self, context, callback)
                return self:get_completions(context, function(response)
                  if response and #response.items == 0 and vim.bo[context.bufnr].filetype == "odin" then
                    response.is_incomplete_forward = true
                    for _, entry in pairs(require("blink.cmp.sources.lsp.cache").entries) do
                      if #entry.response.items == 0 then
                        entry.response.is_incomplete_forward = true
                      end
                    end
                  end
                  callback(response)
                end)
              end,
            },
          },
        },
      },
    },
  },
}
