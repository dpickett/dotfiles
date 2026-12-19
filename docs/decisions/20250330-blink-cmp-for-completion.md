# Blink.cmp for Neovim completion

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2025-03-30                                       |
| Change        | none (recorded at onboarding from commit `613ab21`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

Neovim completion ran on nvim-cmp and its family of source plugins.

## Decision

Completion in Neovim is blink.cmp, configured in `lua/plugins/configs/blink_cmp.lua` with the lsp, path, snippets and buffer sources. It also supplies the LSP client capabilities.

## Alternatives Considered

- **nvim-cmp:** replaced by blink.cmp. It is still in the plugin list, as an explicit source rather than a completion engine, because obsidian.nvim's completion is configured to use it.

## Consequences

Completion sources come from blink.cmp's providers. nvim-cmp stays installed until obsidian.nvim no longer needs it; it is not to be configured as a second completion engine.
