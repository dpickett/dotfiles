# Editor

Installs the same locked Neovim plugin set on every machine, with language servers and their keymaps ready.

Neovim 0.12 is configured in `~/.config/nvim`, with the leader key on space. See [Native Neovim 0.12 stack](../../decisions/20260411-neovim-native-012-stack.md) and [Blink.cmp for Neovim completion](../../decisions/20250330-blink-cmp-for-completion.md).

## Requirements

### Requirement: Locked plugin set

The system SHALL install exactly the plugins in the committed `nvim-pack-lock.json`, at the revisions it records, when Neovim starts on a machine without them. Plugins that need a build step SHALL be built when they are installed or updated: markdown-preview's app dependencies, and treesitter's parsers.

#### Scenario: Fresh machine

- **Given** the repository applied and no plugins installed
- **When** Neovim starts
- **Then** the locked plugins are installed at their recorded revisions, and markdown-preview's app and treesitter's parsers are built

### Requirement: Language servers

The system SHALL enable the lua_ls, html, tailwindcss, eslint, pyright, vimls, solargraph, terraformls and prismals servers with nvim-lspconfig's default settings and blink.cmp's client capabilities. TypeScript SHALL be served by typescript-tools. `:MasonInstallAll` SHALL install the Mason packages listed in `lua/plugins/configs/mason.lua`.

#### Scenario: Ruby file

- **Given** solargraph is installed
- **When** a `.rb` file is opened in a project
- **Then** solargraph attaches to the buffer

### Requirement: LSP keymaps on attach

The system SHALL install the same buffer-local LSP keymaps whenever any language server attaches, typescript-tools included: `gd` definition, `gD` declaration, `gi` implementation, `gr` references, `K` hover, `<leader>D` type definition, `<leader>ca` code action, `<leader>ls` and insert-mode `<C-k>` signature help, `[d` and `]d` diagnostics, `<leader>q` diagnostics to the location list, `<leader>lf` diagnostic float, and `<leader>wa`, `<leader>wr`, `<leader>wl` for workspace folders.

#### Scenario: TypeScript buffer

- **Given** typescript-tools attaches to a `.ts` buffer
- **When** the user presses `gd` on a symbol
- **Then** Neovim jumps to its definition

### Requirement: Pickers and files

The system SHALL provide pickers under `<leader>f`, built on mini.pick and mini.extra. `<leader>fa` SHALL search all files, hidden and ignored included. Every `vim.ui.select` prompt SHALL use the mini.pick UI. `<C-n>` SHALL toggle mini.files in the current directory, and `<leader>e` SHALL open it with the current file selected.

#### Scenario: Code action menu

- **Given** a language server offers code actions
- **When** the user presses `<leader>ca`
- **Then** the actions are shown in a mini.pick picker

### Requirement: Hunks in the gutter

The system SHALL mark added, changed and deleted lines in the sign column with `+`, `~` and `_` through mini.diff. `<leader>hs`, `<leader>hr` and `<leader>hp` SHALL stage a hunk, reset it and toggle the overlay. `[c` and `]c` SHALL move between hunks.

#### Scenario: Edited line

- **Given** a tracked file
- **When** a line is changed
- **Then** a `~` is shown beside it
