# App-owned settings

Changes only the settings it owns in files that applications also write, never manages machine-local state, and removes files it has retired.

See [Partial management of files apps also write](../../decisions/20231122-modify-templates-for-app-owned-files.md) and [Settings forms every machine accepts](../../decisions/20261226-settings-forms-every-machine-accepts.md).

## Requirements

### Requirement: Git settings by include

The system SHALL set `include.path` in `~/.gitconfig` to `~/.antidote_plugins/gitconfig/gitconfig_base.ini` and leave every other setting in the file as it is.

#### Scenario: Machine-specific git setting

- **Given** `~/.gitconfig` holds a credential helper set on this machine
- **When** the repository is applied
- **Then** the credential helper is unchanged and the shared settings are included

### Requirement: Claude Code settings

The system SHALL set `statusLine` in `~/.claude/settings.json` to run `~/.claude/statusline.sh`, and `attribution` to an object holding an empty `commit`, an empty `pr` and `sessionUrl` false, and leave every other key as Claude Code wrote it. When the file does not exist, it SHALL create it holding only those two keys. It SHALL use the object form rather than the shorter `attribution` false, which Claude Code accepts only from version 2.1.281.

#### Scenario: Model chosen in Claude Code

- **Given** Claude Code has written a model and enabled plugins into its settings
- **When** the repository is applied
- **Then** the model and plugins are unchanged and `statusLine` points at the managed script

#### Scenario: Commit written by the agent

- **Given** the repository is applied on a machine running Claude Code 2.1.183 or newer
- **When** Claude Code writes a commit message or a pull request description
- **Then** it carries no `Co-Authored-By` trailer, no session link and no "Generated with" line

#### Scenario: Claude Code too old for the boolean form

- **Given** a machine running a Claude Code older than 2.1.281, which rejects `attribution` as a boolean
- **When** the repository is applied
- **Then** the settings file loads without a validation warning and the agent still attributes nothing to itself

### Requirement: Machine-local state left alone

The system SHALL never create, change or remove `~/.config/herdr/workspaces` or `~/.config/DankMaterialShell/plugin_settings.json`. It SHALL not apply `AGENTS.md`, `CHANGELOG.md` or `docs/` from the repository into `$HOME`.

#### Scenario: Private manifests

- **Given** the private manifests repository is cloned into `~/.config/herdr/workspaces`
- **When** the repository is applied
- **Then** the manifests and their git history are untouched

### Requirement: Retired files removed

The system SHALL delete files it used to manage and has retired, when the repository is applied: the hyprlang Hyprland configs, asdf's files and plugin, the old Claude status line script, `~/.config/keyd` and the hyprlock config.

#### Scenario: Upgrading an older machine

- **Given** a machine that still has `~/.config/hypr/hyprland.conf` and `~/.tool-versions` from an earlier version
- **When** the repository is applied
- **Then** both files are removed
