# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Plannotator runs in remote mode by default in every shell.
### Fixed

- `chezmoi apply` no longer strips hyprmoncfg's include line from the applied Hyprland config; `hyprland.lua.tmpl` regenerates it when hyprmoncfg is installed.
