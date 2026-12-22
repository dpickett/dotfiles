# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Plannotator runs in remote mode by default in every shell.
- Leader backslash toggles a left-docked layout on the active workspace: a column about 2550px wide flush against its left edge, for a lone browser on the ultrawide. Pressing again restores the full width; state is per workspace and a Hyprland reload clears it.

### Fixed

- `chezmoi apply` no longer strips hyprmoncfg's include line from the applied Hyprland config; `hyprland.lua.tmpl` regenerates it when hyprmoncfg is installed.

### Removed

- The pi agent no longer loads the pi-telegram and pi-permission-system extensions.
