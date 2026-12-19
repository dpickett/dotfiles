# Spec Changes: ergo-keymap

The exact edits this change makes to the capability specs. Each entry carries the full text it will have in the spec. Story PRs apply entries as they ship; `delta-archive` applies anything left and then freezes this file in the archive.

## capabilities/desktop-session.md

### ADDED Requirement: Fullscreen without the function row

The system SHALL make the active window fullscreen, and maximise it, from the leader submap. Neither action SHALL need F11 or two held modifiers.

#### Scenario: Fullscreen from the leader

- **Given** a tiled window is focused
- **When** the user taps the leader, then the fullscreen key
- **Then** the window fills the screen and the submap exits

### REMOVED Requirement: Application chords

Reason: every app, SSB and action is in the leader submap, and the `SUPER + ALT` chords hold two left-hand modifiers while the same hand reaches. They were kept only while the leader was new.
