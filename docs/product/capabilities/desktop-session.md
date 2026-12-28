# Desktop session

Runs a Hyprland session on top of launcher-os, with app and window bindings, a leader key, and idle, lock, lid and monitor handling.

`hyprland.lua` loads launcher-os's autostart, environment, and window-manager and media bindings, then this repository's files. Bindings defined by launcher-os are not described here. See [Hyprland layered on launcher-os](../../decisions/20250921-hyprland-on-launcher-os.md).

## Requirements

### Requirement: Survives a missing launcher-os

The system SHALL load each launcher-os file, the generated monitor profile, and its own binding files through a guarded load. A file that is missing or fails to load SHALL be logged and skipped, and the rest of the configuration SHALL still apply. The launcher-os location SHALL be `/etc/launcher-os/hypr` when that directory exists when the repository is applied, and `/usr/local/share/launcher-os/default/hypr` otherwise.

#### Scenario: No monitor profile yet

- **Given** hyprmoncfg has not written `monitors.lua`
- **When** Hyprland starts
- **Then** the session starts with every other binding and rule in place

### Requirement: Leader submap

The system SHALL enter a leader submap when right Alt (`code:191`, from keyd) is pressed. Inside it, each bare key SHALL run one action and leave the submap. B, M, W, P, F, K, O and T SHALL launch-or-focus the browser, music, Signal, Slack, the file explorer, Obsidian, Chromium and herdr. G, C and Z SHALL launch-or-focus the Gmail, Google Calendar and Zoom SSBs, and X the NextNotes PWA. N SHALL show Waydroid, R SHALL reset the monitors, backslash SHALL toggle the left-docked layout, and the digits 1 to 0 SHALL switch to workspaces 1 to 10. Any other key SHALL leave the submap without acting.

#### Scenario: Open the calendar

- **Given** the user is in any app
- **When** they tap right Alt, then C
- **Then** the Google Calendar SSB is focused or opened, and the next key behaves normally

#### Scenario: Wrong key

- **Given** the leader submap is active
- **When** the user presses a key it does not bind
- **Then** the submap exits and nothing else happens

### Requirement: Left-docked layout toggle

The system SHALL toggle a left-docked layout on the active workspace when leader backslash is pressed. The first press SHALL narrow the workspace to a column about 2550px wide, flush against its left edge with 10px margins; the next press SHALL restore the full width. State SHALL be per workspace: toggling one workspace SHALL NOT affect another, and a Hyprland reload SHALL drop toggled layouts. On a monitor narrower than the column the right gap SHALL clamp to zero so windows stay on screen.

#### Scenario: Narrow the active workspace

- **Given** a tiled window spans the full width of the active ultrawide workspace
- **When** the user presses leader backslash
- **Then** the workspace narrows to a column about 2550px wide flush against the left edge with 10px margins, and other workspaces keep their width

#### Scenario: Restore the full width

- **Given** the active workspace is left-docked
- **When** the user presses leader backslash again
- **Then** the workspace returns to its full width

### Requirement: Application chords

The system SHALL also bind each leader action except workspace switching to `SUPER + ALT + <key>`, with the same key, except Google Calendar, which is `SUPER + ALT + 0`.

#### Scenario: App already open

- **Given** Slack is running on another workspace
- **When** the user presses `SUPER + ALT + P`
- **Then** Slack's window is focused and no new instance starts

### Requirement: Home-row window focus

The system SHALL move focus left, down, up and right with `SUPER + H/J/K/L`, and swap the active window in that direction with `SUPER + SHIFT + H/J/K/L`. `SUPER + S` SHALL toggle the split and `SUPER + Tab` SHALL switch to the previous workspace. These bindings SHALL replace launcher-os's `SUPER + J`.

#### Scenario: Focus right

- **Given** two windows side by side with the left one focused
- **When** the user presses `SUPER + L`
- **Then** the right window is focused

### Requirement: Binary names per machine

The system SHALL launch Vivaldi and Spotify by the binary name the machine has when the repository is applied: `vivaldi-stable` or `vivaldi`, `spotify-launcher` or `spotify`. SSBs SHALL use the same Vivaldi binary.

#### Scenario: Arch Linux

- **Given** `spotify-launcher` is on PATH
- **When** the user opens music from the leader
- **Then** `spotify-launcher` is run

### Requirement: Dictation

The system SHALL start handy hidden when Hyprland starts, and SHALL toggle voice-to-text with `SUPER + SHIFT + space` or `SUPER + SHIFT + period`.

#### Scenario: Toggle dictation

- **Given** handy is running
- **When** the user presses `SUPER + SHIFT + space`
- **Then** handy starts or stops recording

### Requirement: Idle, lock and suspend

When the session is idle the system SHALL dim the backlight to 10% at 3 minutes, lock through DMS at 5 minutes, turn displays off at 5.5 minutes, and suspend at 10 minutes. Activity SHALL restore the backlight and displays. Before sleep it SHALL lock the session. After waking it SHALL reset the monitors.

#### Scenario: Away from the desk

- **Given** no input for 5 minutes
- **When** the timeout passes
- **Then** the DMS lock screen is shown

### Requirement: Lid switch

When the lid closes, the system SHALL turn off the built-in display (`eDP-1`) if the machine is on AC power and an external monitor is connected, and otherwise lock and suspend. When the lid opens it SHALL turn the built-in display back on: auto-positioned beside external monitors, or at the origin at scale 1 when there are none. Both SHALL work while the screen is locked.

#### Scenario: Docked

- **Given** a laptop on AC with an external monitor
- **When** the lid closes
- **Then** the built-in display turns off and the session keeps running

#### Scenario: Unplugged

- **Given** a laptop on battery
- **When** the lid closes
- **Then** the session locks and the machine suspends

### Requirement: Monitor reset

The system SHALL turn every display off and on and reload Hyprland when leader R is pressed, and after resume from sleep.

#### Scenario: Display lost after wake

- **Given** an external monitor stays blank after resume
- **When** the user presses leader R
- **Then** the displays are power-cycled and the configuration is reloaded

### Requirement: Window rules

The system SHALL float Waydroid windows and render Ghostty windows, the herdr window included, at 80% opacity. The vicinae launcher layer SHALL be blurred without animation. `caps:ctrl_modifier` SHALL make Caps Lock a Control key on every keyboard.

#### Scenario: Waydroid

- **Given** the tiling layout is active
- **When** Waydroid's full UI opens
- **Then** its window floats
