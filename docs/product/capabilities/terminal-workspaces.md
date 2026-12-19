# Terminal workspaces

Brings up each project as a herdr workspace from its manifests, starts its services on demand, and finds the herdr terminal from anywhere on the desktop.

`herdr-ws` turns manifests into herdr CLI calls. Personal manifests are read from `~/.config/herdr/workspaces/<project>.toml`, a private repository this one never manages; `HERDR_WORKSPACES_DIR` overrides the location. A project's checked-in manifest is `.herdr/workspace.toml` in its checkout. See [herdr workspaces from manifests](../../decisions/20260813-herdr-workspace-manifests.md).

## Requirements

### Requirement: Manifest merge

The system SHALL build a project's manifest from its personal manifest, then replace the personal `tab` and `service` lists with the checked-in manifest's lists where it has them. The checked-in manifest SHALL be looked for in the current worktree first, then the main checkout, then the personal manifest's `cwd`. A project with neither manifest SHALL be an error naming the expected personal path.

#### Scenario: Services from the checkout

- **Given** a personal manifest with `cwd` and tabs, and a checked-in manifest with services
- **When** the project's services are listed
- **Then** the checked-in services are listed and the personal tabs are kept

### Requirement: Summon a project

`herdr-ws up <project>` SHALL focus the herdr workspace labelled with the project's name if one exists. Otherwise it SHALL create the workspace in the manifest's `cwd`, rename its first tab to the first manifest tab, create the other tabs, run each tab's `command`, and focus the first tab. A project without a `cwd` SHALL not be summoned, and the error SHALL say to add a personal manifest.

#### Scenario: Already up

- **Given** a workspace labelled `acme` exists
- **When** `herdr-ws up acme` runs
- **Then** that workspace is focused and no tabs or commands are created

#### Scenario: Only a checked-in manifest

- **Given** a project with `.herdr/workspace.toml` and no personal manifest
- **When** `herdr-ws up` is run for it
- **Then** it exits with an error explaining that a personal manifest must say where the project lives

### Requirement: Adopt a workspace

`herdr-ws adopt <project> --workspace <id>` SHALL apply the project's tabs to a workspace herdr has already created, such as one from `herdr worktree open`. It SHALL skip tabs that already exist and never rerun a command in a pane that already has one. It SHALL prefer the workspace's own checkout's manifest. A project with no manifest SHALL be left alone without error.

#### Scenario: Worktree workspace

- **Given** herdr opened a worktree workspace for a repository with a checked-in manifest
- **When** it is adopted
- **Then** the worktree's own manifest's tabs are created in it

### Requirement: Lazy services

`herdr-ws services <project>` SHALL list the project's services. `herdr-ws service <project> <name>` SHALL focus the tab of that name if it exists, and otherwise create it and run the service's command. The service SHALL start in the focused workspace when it belongs to the project, so a worktree's services run in that worktree, and SHALL otherwise bring the project up first.

#### Scenario: Start a server once

- **Given** the project's `server` service is not running
- **When** it is started twice
- **Then** the first call creates a `server` tab running its command, and the second focuses that tab

### Requirement: Pickers in herdr

The system SHALL bind, in herdr with prefix `ctrl+a`: `prefix+t` to a fuzzy picker over manifests that summons the chosen project, `prefix+shift+s` to a picker over the current project's services that starts the chosen one, `prefix+alt+g` to lazygit, `prefix+w` to the workspace picker and `prefix+g` to goto. Outside a project workspace, or in a project without services, the service picker SHALL say so and close.

#### Scenario: Not in a project

- **Given** the focused workspace matches no manifest
- **When** the user presses `prefix+shift+s`
- **Then** the popup says it is not in a project workspace and closes

### Requirement: Find the herdr terminal

The system SHALL open the herdr terminal from the desktop with leader T. With no herdr window, it SHALL start Ghostty running herdr under its own window class. Coming from another app, it SHALL focus the most recently used herdr window. From inside a herdr window, it SHALL move to the next one, ordered by workspace and then position, and wrap.

#### Scenario: Cycling

- **Given** two herdr windows and the first is focused
- **When** the user taps leader T twice
- **Then** focus moves to the second window, then back to the first

### Requirement: herdr settings

The system SHALL configure herdr with the Catppuccin theme, new panes following the current directory, mouse capture, copy on select, a confirmation before closing, and agents resumed when a session is restored.

#### Scenario: Restore

- **Given** a herdr session with Claude Code running in a pane
- **When** the session is restored
- **Then** the agent is resumed in that pane
