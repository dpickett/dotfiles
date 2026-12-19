# DMS owns the lock screen

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-08-13                                       |
| Change        | none (recorded at onboarding from commit `4836148`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

The desktop shell is DankMaterialShell (DMS), which implements its own session lock with the Wayland `ext-session-lock-v1` protocol. Locking was moved to hyprlock in 2025-12.

## Decision

The screen is locked by DMS. hypridle's `lock_cmd` calls `dms ipc call lock lock`, matching the lock keybinding.

## Alternatives Considered

- **hyprlock:** used from 2025-12 to 2026-08. Running it from hypridle raced DMS's own session lock for `ext-session-lock-v1` and killed DMS on every idle lock.

## Consequences

Locking depends on DMS running. There is no lock-screen configuration in this repository.
