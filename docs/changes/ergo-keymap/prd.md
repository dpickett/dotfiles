# PRD: Ergonomic keymap

| Change id    | `ergo-keymap` |
| :----------- | :------------ |
| Product lead | Dan Pickett   |
| Tracker item | none yet      |
| Status       | draft         |

## Goals and Context

The desktop keymap held one or two modifiers under the left hand for most actions, while that same hand reached for the key. That sustained static load on the left hand is what this change removes. [Leader submap over held modifiers](../../decisions/20261022-leader-submap-over-held-modifiers.md) set the direction, and its first step has shipped: home-row focus on `SUPER + HJKL`, and a leader submap on right Alt that covers every app and workspace.

What remains is finishing the move: retire the two-modifier chords the leader now duplicates, give fullscreen a binding that needs no function row, and check the other tools' bindings against the same rule.

## What This Change Is

- Retiring the `SUPER + ALT + <key>` application chords that the leader submap covers.
- Fullscreen and maximise without F11 and without two held modifiers.
- An audit of herdr and Neovim bindings that hold a left-hand modifier while the same hand reaches, with each one moved or kept for a stated reason.
- Bindings change only in this repository: Hyprland through `application_bindings.lua.tmpl`, herdr through its config, Neovim through its mappings.

## What This Change Isn't

- Changing keyd, the leader key or one-shot modifiers. They live in the launcher-os flake.
- Rewriting launcher-os's own window-manager bindings upstream. Overriding them here is an open question.
- Keyboard firmware layouts (Glove80, Perixx).
- macOS bindings.

## Who It Serves and Why

### Owner

- **Functional:** reach every frequent desktop action with bare keys or a single modifier, without holding a left-hand modifier while that hand reaches.
- **Emotional:** trust that the old chords are gone because the new ones are better, not because muscle memory was broken without warning.

## Hypotheses and Measures

### Hypothesis 1

| We believe that:         | removing the two-modifier app chords stops the left hand from defaulting to them |
| :----------------------- | :------------------------------------------------------------------------------- |
| To verify that, we will: | count the bindings in this repository that need two held modifiers               |
| And measure:             | the count before and after                                                       |
| We are right if:         | no app launch or workspace switch in this repository needs two held modifiers    |

## What It Needs to Do

### Retire the app chords (launch)

Every `SUPER + ALT` app chord is removed once its leader key exists.

### Fullscreen without the function row (launch)

Fullscreen and maximise each have a binding with at most one modifier, or a leader key.

### Audit herdr and Neovim (after launch)

A list of bindings that hold a left-hand modifier while reaching, each either moved or kept for a reason.

## Supporting Details

### Product Inspiration

Leader-key and submap keymaps in editors (Spacemacs, Neovim's `<leader>`): one tap, then a bare key.

## Technical Notes

- `hl.bind` stacks rather than replaces, so a launcher-os binding this repository redefines must be unbound first.
- An uncommitted edit on the `ergo/keymap` branch binds `SUPER + SHIFT + Return` to fullscreen and `SUPER + Return` to maximise, because the Glove80 has no function row on its base layer. `SUPER + SHIFT + Return` is a two-modifier chord.
- **Open question:** should this change also override launcher-os's two-modifier bindings (about ten, such as moving a window to a workspace) from this repository?

## Milestones

### Milestone 1

_We know we are done when no app launch, workspace switch or fullscreen action in this repository needs two held modifiers._
