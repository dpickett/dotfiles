# Architecture

A chezmoi source directory that chezmoi renders into `$HOME`, plus install scripts it runs once, layered on external system configuration it does not own.

Current state only. Rationale lives in [decisions](../decisions/); planned work lives in [changes](../changes/).

## Context

```text
 this repository ──chezmoi apply──▶ $HOME (applied state)
        │                              │
        │ run_once_ scripts            ├─ read by zsh, Neovim, Ghostty, herdr, Hyprland, Claude Code, pi
        ▼                              │
 package managers, installers          └─ alongside files it does not own:
 (nix, pacman, apt, dnf, zypper,          ~/.config/herdr/workspaces  (private manifests repository)
  brew, curl | sh, go install)            ~/.custom.zsh                (machine-local shell)
                                          hyprmoncfg-monitors.lua      (written by hyprmoncfg)
 launcher-os ──▶ Hyprland defaults, launch-or-focus helper, keyd (NixOS flake)
 DankMaterialShell ──▶ panel, lock screen
```

- **chezmoi** reads this repository and writes the applied state. Templates see the OS, the OS release and which binaries and paths exist.
- **launcher-os** provides Hyprland defaults, `launch-os-launch-or-focus.sh`, and on NixOS keyd and `/etc/launcher-os`.
- **DankMaterialShell (DMS)** provides the panel and the lock screen.
- **hyprmoncfg** writes the monitor layout (`hyprmoncfg-monitors.lua`) from the profiles in `~/.config/hyprmoncfg/profiles`. `hyprland.lua.tmpl` loads its generated rules last when hyprmoncfg is installed.
- **The private manifests repository** is cloned into `~/.config/herdr/workspaces` and holds one personal manifest per project.

## Components

- **Bootstrap.** `run_once_install_packages.sh.tmpl` at the root, `run_once_install*` under each `dot_antidote_plugins/<tool>/`, and `run_once_after_*` for steps that need files applied earlier in the same run (mise tools, herdr plugins). `dot_local/lib/chezmoi/utils.sh` holds `install_packages`, which picks the package manager. Templated install scripts source it from the source directory.
- **Shell.** `dot_zshrc.tmpl` loads antidote with `dot_zsh_plugins.txt`, initialises starship, and sources `dot_aliases`, `~/.custom.zsh` and `dot_zsh/*.zsh`. Each `dot_antidote_plugins/<tool>/` is an antidote plugin: a `*.plugin.zsh` that sets PATH or initialises the tool, plus its install script. `private_dot_ssh/private_config` sets keepalives.
- **Desktop.** `dot_config/hypr/hyprland.lua.tmpl` loads launcher-os and then `application_bindings.lua.tmpl` (app chords, home-row focus, leader submap), `lid-switch.lua`, `monitors`, and hyprmoncfg's generated monitor rules last when hyprmoncfg is installed. `hypridle.conf` handles idle. `scripts/` holds the lid and monitor-reset scripts. Waybar, swayosd, vicinae and uwsm environment config sit beside it.
- **Terminals.** Ghostty (`dot_config/ghostty/config`) is the terminal. `dot_config/herdr/config.toml` configures herdr. `dot_local/bin/` holds `herdr-ws` (Python, standard library only) and the gum pickers `herdr-ws-pick` and `herdr-svc-pick`, plus `herdr-focus` (zsh, with `hyprctl` and `jq`). Alacritty, tmux, tpm, tmux-powerline and sesh are still configured.
- **Editor.** `dot_config/nvim`: `init.lua` loads `lua/core` (options, mappings, the `LspAttach` keymaps) and `lua/plugins/init.lua` (the `vim.pack` spec, plugin setup), with `lua/lsp_setup.lua` enabling servers. `nvim-pack-lock.json` pins plugin revisions.
- **App-owned files.** `modify_dot_gitconfig` and `dot_claude/modify_settings.json` are `modify_` templates. `dot_claude/executable_statusline.sh` renders the Claude Code status line. `dot_pi/agent/settings.json` configures pi.
- **Lifecycle lists.** `.chezmoiignore` lists targets never managed. `.chezmoiremove` lists retired targets to delete.

## Domain Model

- A **project** has at most one personal manifest (`<workspaces>/<project>.toml`: `label`, `cwd`, `[[tab]]`, `[[service]]`) and at most one checked-in manifest (`<checkout>/.herdr/workspace.toml`: `[[tab]]`, `[[service]]`). Each `tab` and `service` has a `name` and an optional `command`.
- A project maps to one herdr **workspace**, matched by label. A worktree workspace is matched through its repository name instead. A tab maps to a herdr tab of the same label, and a running service is a tab named after it.

## Contracts

- **`herdr-ws` CLI:** `list`, `current`, `up <project>`, `adopt <project> --workspace <id>`, `services <project>`, `service <project> <service>`. It exits non-zero with a message on error. `HERDR_WORKSPACES_DIR` overrides the manifests directory.
- **herdr CLI** (used by `herdr-ws`): `workspace list|get|create|focus`, `tab list|create|rename|focus`, `pane list|run`. Create commands take flags, operations take positional ids, and results are JSON.
- **Hyprland:** bindings use `hl.bind`, `hl.unbind` and `hl.define_submap`. Scripts drive Hyprland with `hyprctl dispatch '<hl.dsp...>'` and `hyprctl eval '<hl...>'`, never `hyprctl keyword`.
- **Leader key:** keyd sends `code:191` for right Alt. Hyprland binds the keycode, not a key name.
- **Window class:** `herdr-focus` launches Ghostty with class `com.mitchellh.ghostty-herdr`, and finds herdr windows by it.
- **Claude Code status line:** reads Claude Code's JSON on stdin (`workspace.current_dir`, `model.display_name`, `context_window.used_percentage`) and prints one line.

## Invariants

- **No host, client or secret data in tracked files.** By convention only; nothing checks it. See [Public repository](../decisions/20260813-public-repository.md).
- **A missing launcher-os or monitor profile does not break Hyprland.** Every external file is loaded through `pcall`.
- **Applying never overwrites what an app wrote to a shared file,** except the keys this repository owns. Enforced by the `modify_` templates and the conditional hyprmoncfg include in `hyprland.lua.tmpl`.
- **Optional installers exit 0.** The herdr plugin script warns and returns instead of failing the apply.
- **The plugin lockfile matches the plugin spec.** It is regenerated after every plugin change; nothing checks it.
- **Repository docs stay out of `$HOME`.** `.chezmoiignore` lists `AGENTS.md`, `CHANGELOG.md` and `docs/`.
