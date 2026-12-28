# Dotfiles

A public chezmoi source that turns a fresh Arch Linux, NixOS or macOS machine into one developer's workstation.

## Vision

One `chezmoi init --apply` sets up a machine the way its owner works: the shell, the editor, the desktop, project workspaces and the tooling agents run in. Changes made on one machine travel to the others through this repository. Because the repository is public, it holds the setup but none of the private data. Host names, client projects and secrets live elsewhere and are read from outside it.

## Users

- **The owner:** applies it to each of their machines, and changes their setup by editing it here.
- **Agents editing the repository:** change the source files under chezmoi's naming rules, guided by `AGENTS.md` and these docs.

## Capabilities

- [Machine bootstrap](capabilities/machine-bootstrap.md): Installs the packages, runtimes and tools a fresh machine needs when the repository is first applied.
- [Shell environment](capabilities/shell-environment.md): Gives every terminal the same zsh, with plugins, prompt, aliases and PATH, and a terminal that survives dropped SSH connections.
- [Desktop session](capabilities/desktop-session.md): Runs a Hyprland session on top of launcher-os, with app and window bindings, a leader key, and idle, lock, lid and monitor handling.
- [Terminal workspaces](capabilities/terminal-workspaces.md): Brings up each project as a herdr workspace from its manifests, starts its services on demand, and finds the herdr terminal from anywhere on the desktop.
- [Editor](capabilities/editor.md): Installs the same locked Neovim plugin set on every machine, with language servers and their keymaps ready.
- [App-owned settings](capabilities/app-owned-settings.md): Changes only the settings it owns in files that applications also write, never manages machine-local state, and removes files it has retired.
- [Agent tooling](capabilities/agent-tooling.md): Configures the Claude Code status line, document and terminal annotation in herdr, and the pi agent.

## Non-goals

- Configuration shared across a team or for other people's machines. It is one person's setup.
- Secrets, host names and client project data. See [Public repository](../decisions/20260813-public-repository.md).
- System-level configuration owned by the launcher-os flake on NixOS, such as keyd and `/etc`.
- Windows and WSL.
- The Hyprland window-manager and media bindings that launcher-os provides.

## Known limitations

- **Changed install scripts don't run again unless their contents change.** A `run_once_` script runs once per content hash. A tool removed by hand is not reinstalled until the script changes or chezmoi's script state is cleared.
- **Package installs on Linux, other than NixOS, need `sudo`.** `chezmoi apply` prompts for it.
- **The launcher-os shell plugin assumes the Arch install path.** On NixOS it adds a directory that does not exist to PATH. Tracked in [#11](https://github.com/dpickett/dotfiles/issues/11).
- **Some tools install at a fixed version.** fzf (v0.60.3) and Go (1.24.1, outside NixOS) are pinned in their install scripts and are not upgraded by this repository.
- **tmux, sesh and tmux-powerline are still installed** although project work has moved to herdr.

## Glossary

- **Source state:** the files in this repository, named by chezmoi's conventions (`dot_`, `executable_`, `private_`, `modify_`, `run_once_`, `.tmpl`). _Avoid:_ dotfiles (ambiguous with the applied files).
- **Applied state:** the files chezmoi writes into `$HOME` from the **source state**. Never edited directly.
- **launcher-os:** an external set of Hyprland defaults and helper scripts, installed on Arch under `/usr/local/share/launcher-os` and by a NixOS flake under `/etc/launcher-os`.
- **Leader:** right Alt, remapped by keyd, which enters the **leader submap**. _Avoid:_ hyper key, F13.
- **Leader submap:** a Hyprland submap of bare keys, each running one action and returning to normal bindings.
- **Launch-or-focus:** focus an app's window if one exists, otherwise start the app.
- **SSB:** a site-specific browser window, a web app opened with `vivaldi --app=<url>` (Gmail, Google Calendar, Zoom).
- **PWA:** a web app installed in Vivaldi, opened with `--app-id=<id>` and found by the id in its window class (NextNotes). The id hashes the app's manifest id, so it should match on every machine that installed the app from the same URL. _Avoid:_ SSB, which opens a URL rather than an installed app.
- **Manifest:** a TOML file describing a project for `herdr-ws`. A **personal manifest** lives in the private manifests repository and says where the project lives. A **checked-in manifest** (`.herdr/workspace.toml` in the project) says what it runs.
- **Tab:** an eager part of a **manifest**, created when the workspace comes up.
- **Service:** a lazy part of a **manifest**, started only when asked for. _Avoid:_ server, process.
