return {
  "HiPhish/rainbow-delimiters.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  config = function()
    local rainbow_delimiters = require("rainbow-delimiters")

    vim.g.rainbow_delimiters = {
      strategy = {
        [""] = function(bufnr)
          if vim.bo[bufnr].buftype ~= "" then
            return nil
          end
          if vim.bo[bufnr].filetype == "" then
            return nil
          end

          local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
          if not ok or not parser then
            return nil
          end

          return rainbow_delimiters.strategy.global
        end,
      },
    }
  end,
}
