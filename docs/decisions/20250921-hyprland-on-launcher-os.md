# Hyprland layered on launcher-os

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2025-09-21                                       |
| Change        | none (recorded at onboarding from commit `41324ab`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

The Linux desktop is Hyprland. launcher-os provides a set of Hyprland defaults (autostart, environment, window-manager and media bindings) and the `launch-os-launch-or-focus.sh` helper. It is installed at `/usr/local/share/launcher-os` on Arch, and by a NixOS flake at `/etc/launcher-os` on NixOS.

## Decision

`hyprland.lua` loads launcher-os's defaults first and adds this repository's configuration after them: application bindings, lid switch, monitor profile, rules and options. Each file is loaded through a `pcall`-guarded `source()`, so a missing or broken launcher-os install logs an error instead of taking the session down. The launcher-os path is chosen when the template is applied.

## Alternatives Considered

None were written down.

## Consequences

- This repository holds only what differs from launcher-os. Window-manager and media bindings are launcher-os's.
- A launcher-os release can change bindings without a change here. A binding this repository needs to replace must be unbound first (`hl.unbind`), because `hl.bind` stacks.
- The launcher-os shell plugin does not follow the NixOS path yet ([#11](https://github.com/dpickett/dotfiles/issues/11)).
