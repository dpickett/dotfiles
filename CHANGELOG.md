# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- SSH settings for particular hosts can go in `~/.ssh/config.local`, which chezmoi does not manage.
- Leader X and `SUPER + ALT + X` open the NextNotes PWA, or focus it when it is already open.
- Claude Code attributes nothing to itself on any machine: the commits and pull requests it writes carry no `Co-Authored-By` trailer, session link or "Generated with" line, which is what `AGENTS.md` has asked for all along. The settings template spells this out key by key, so it holds on machines whose Claude Code predates the one-word `attribution` setting instead of silently reverting to the default byline there.
- Plannotator runs in remote mode by default in every shell.
- Leader backslash toggles a left-docked layout on the active workspace: a column about 2550px wide flush against its left edge, for a lone browser on the ultrawide. Pressing again restores the full width; state is per workspace and a Hyprland reload clears it.

### Changed

- Up to 12 Plannotator reviews can be open at once. Sessions use ports 19432 to 19443 instead of only 19432; forward the whole range on machines that reviews are opened from.
- pi's default thinking level is `low`. The local Qwen4 model maps `medium` to `high` reasoning effort, which made it over-check its work; raise the level inside pi for harder tasks.

### Fixed

- `chezmoi apply` no longer strips hyprmoncfg's include line from the applied Hyprland config; `hyprland.lua.tmpl` regenerates it when hyprmoncfg is installed.

### Removed

- The pi agent no longer loads the pi-telegram and pi-permission-system extensions.
