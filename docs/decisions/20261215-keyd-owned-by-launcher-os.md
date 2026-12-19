# keyd owned by launcher-os

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-12-15                                       |
| Change        | none (recorded at onboarding from commit `019c22b`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

keyd remaps right Alt to the leader key and provides one-shot modifiers on the external keyboard. Its configuration is system-level (`/etc/keyd`) and needs a running service.

## Decision

keyd's package and configuration belong to the launcher-os flake (`services.keyd`). This repository does not install, configure or start keyd, and it deletes the old `~/.config/keyd` through `.chezmoiremove`.

## Alternatives Considered

- **keyd config in this repository:** first kept in `~/.config/keyd`, then deployed to `/etc/keyd` by an install script that left the service to be started by hand. Replaced so that one system-level owner holds both the package and `/etc/keyd`.

## Consequences

Changing the leader key or one-shot behaviour is a change to the launcher-os flake, not to this repository. `caps:ctrl_modifier` stays in `hyprland.lua.tmpl`, so the built-in laptop keyboard keeps Caps as Ctrl without keyd.
