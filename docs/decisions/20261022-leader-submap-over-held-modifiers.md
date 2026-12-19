# Leader submap over held modifiers

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-10-22                                       |
| Change        | none (recorded at onboarding from commit `b99dc26`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

Most Hyprland bindings required holding one or two modifiers under the left hand while the same hand reached for a key. That puts a sustained static load on the left hand, which the keymap has to stop doing.

## Decision

Frequent desktop actions are bare keys inside a leader submap.

- Right Alt is remapped by keyd to a key Hyprland sees as `code:191`, which enters the `leader` submap. A key there runs its action and leaves the submap. Any unbound key leaves it too.
- The leader holds app launch-or-focus and workspace switching (digits 1 to 0).
- Window focus and swapping move to `SUPER + HJKL` and `SUPER + SHIFT + HJKL` on the home row.
- New bindings avoid two-modifier chords and avoid holding a left-hand modifier while that hand reaches.

## Alternatives Considered

- **Binding `F13` by name:** layout `us` gives FK13 no keysym, so the name never matches.
- **Binding `Alt_R` directly:** right Alt stays held into the next key, so the submap's unmodified bindings never match.
- **Chaining one-shot modifiers (SUPER then ALT):** lands about 60% of the time. One-shot modifiers are kept for single modifiers on the external keyboard.

## Consequences

- The previous `SUPER + ALT` application chords are still bound during the transition. Retiring them is the open change [`ergo-keymap`](../changes/ergo-keymap/prd.md).
- The leader depends on keyd's remap, which lives in the launcher-os flake ([keyd owned by launcher-os](20261215-keyd-owned-by-launcher-os.md)).
