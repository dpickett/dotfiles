# Native Neovim 0.12 stack

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-04-11                                       |
| Change        | none (recorded at onboarding from commit `fc44d3f`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

Neovim 0.12 ships a plugin manager (`vim.pack`) and native LSP configuration (`vim.lsp.config`, `vim.lsp.enable`), and deprecates the `require('lspconfig').<server>.setup()` framework that nvim-lspconfig v3 removes. The configuration carried about 38 plugins, many duplicating what 0.12 or mini.nvim now provide.

## Decision

- **Plugins** are installed by `vim.pack`. The lockfile `nvim-pack-lock.json` is committed, and is regenerated and re-added to chezmoi after `vim.pack.update()`. Build hooks run from `PackChanged` autocmds.
- **LSP** servers are enabled with a single `vim.lsp.enable({...})` call that uses nvim-lspconfig's runtime presets. Capabilities are set once through `vim.lsp.config('*', ...)`. Buffer-local LSP keymaps are installed by one `LspAttach` autocmd.
- **mini.nvim** is the default plugin suite: pick and extra for pickers, files for the file explorer, statusline, tabline, clue and icons for the UI, plus pairs, surround, ai, indentscope and diff. A plugin outside the suite is added only for something mini.nvim does not cover.

## Alternatives Considered

- **lazy.nvim:** replaced by `vim.pack`. vim.pack has no lazy loading, so every plugin loads at startup.
- **lspconfig `setup()` per server, lspsaga, lsp_signature, coc.nvim:** replaced by native LSP.
- **telescope.nvim and fzf-lua:** replaced by mini.pick and mini.extra. The `<leader>f*` prefixes are kept.
- **nvim-tree:** replaced by mini.files.
- **lualine, bufferline, which-key, nvim-web-devicons:** replaced by mini.statusline, mini.tabline, mini.clue and mini.icons.
- **gitsigns, indent-blankline, Comment.nvim, nvim-treesitter-textobjects:** replaced by mini.diff, mini.indentscope, native `gc`, and mini.ai.
- **codecompanion.nvim:** dropped. Claude Code in the terminal is used instead.
- **themery.nvim:** dropped. One theme is used.

## Consequences

- A fresh machine installs exactly the plugins in the lockfile. A plugin removed from the spec must also be removed from the lockfile, or vim.pack reinstalls it.
- Operations gitsigns had and mini.diff lacks (line blame, undo stage) go through fugitive.
