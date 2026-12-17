# Quickstart

With Neovim 0.12.0+, add this to `$MYVIMRC`:

```lua
vim.api.nvim_create_autocmd('User', {
  pattern = 'TSUpdate',
  callback = function()
    require("nvim-treesitter.parsers").xact = {
      install_info = {
        url = 'https://github.com/XvalSystems/tree-sitter-xact.git',
        generate = true,
        branch = "master",
        queries = "queries/xact",
      },
      tier = 2,
    }
  end,
})
```
Run `$MYVIMRC` then do `$TSUpdate`

# Note for Developer

Use `tree-sitter generate` on the **grammar.js** before pushing to github. 
