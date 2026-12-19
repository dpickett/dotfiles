# Design: Ergonomic keymap

> Change: `ergo-keymap`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

- **Bindings:** live in `dot_config/hypr/application_bindings.lua.tmpl`. Actions go into the leader submap first. A direct chord uses at most one modifier, and a right-hand key where there is a choice.
- **Decisions:** [Leader submap over held modifiers](../../decisions/20261022-leader-submap-over-held-modifiers.md)
- **Test seams:** `hyprctl binds -j` lists every active binding with its modifiers, which is how criteria about two-modifier chords are checked.

## Stories

### User story: Fullscreen without the function row

**Blocked by:** none.

**As a** keyboard user on a board with no function row\
**I want to** fullscreen or maximise a window without F11\
**So that** I don't need a layer switch or a two-modifier chord to do it

Starts from the uncommitted edit on `ergo/keymap`. Fullscreen and maximise get leader keys. A direct binding, if kept, uses one modifier.

#### Acceptance Criteria

- [ ] The active window can be made fullscreen from the leader submap.
- [ ] The active window can be maximised from the leader submap.
- [ ] Neither action needs F11 or two held modifiers.

**Spec changes applied:** ADDED Requirement: Fullscreen without the function row.

**Tracker item:**

### User story: Retire the two-modifier app chords

**Blocked by:** none.

**As a** user moving to the leader submap\
**I want** the `SUPER + ALT` app chords removed\
**So that** my left hand stops reaching for them out of habit

#### Acceptance Criteria

- [x] Every app, SSB and action bound to a `SUPER + ALT` chord also has a leader key.
- [ ] No `SUPER + ALT + <key>` binding from this repository is active.
- [ ] The leader submap's actions all still work.

**Spec changes applied:** REMOVED Requirement: Application chords.

**Tracker item:**

### Chore: Audit herdr and Neovim bindings

**Blocked by:** none.

**Why:** the rule against holding a left-hand modifier while reaching applies to every tool, not just Hyprland. herdr's prefix is `ctrl+a`, and several herdr and Neovim bindings add `shift` or `alt` on top of it.

#### Acceptance Criteria

- [ ] A list of herdr and Neovim bindings that hold a left-hand modifier while the same hand reaches, written into this change.
- [ ] Each one is moved, or kept with its reason stated beside it.

**Tracker item:**
