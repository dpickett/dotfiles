# Agent tooling

Configures the Claude Code status line, document and terminal annotation in herdr, and the pi agent.

## Requirements

### Requirement: Claude Code status line

The system SHALL render Claude Code's status line as the repository name from the `origin` remote, the branch, the model and a context gauge, separated by `|`, in Catppuccin Macchiato colours. The branch SHALL carry `*` when there are uncommitted changes and `?` when there are untracked files. The gauge SHALL show ten cells and the percentage of context used, green below 50%, yellow from 50% and red from 80%. A part with no value SHALL be left out.

#### Scenario: Busy session

- **Given** a session in a repository with uncommitted changes and 85% of context used
- **When** the status line renders
- **Then** it shows the repository, the branch with `*`, the model, and a red gauge with eight filled cells and `85%`

#### Scenario: Outside a repository

- **Given** Claude Code running in a directory that is not a git repository
- **When** the status line renders
- **Then** it shows only the model and the gauge

### Requirement: Annotation keys in herdr

The system SHALL bind herdr-annotate's actions under the herdr prefix: `a` to annotate text, `shift+a` to copy annotations as context, `m` to manage annotations, `o` to review the documents in the current folder, and `shift+o` to review the agent's last reply.

#### Scenario: Review a reply

- **Given** herdr-annotate is installed and an agent has replied in the focused pane
- **When** the user presses `prefix+shift+o`
- **Then** the reply opens for review in Plannotator

### Requirement: pi agent settings

The system SHALL configure the pi agent with a local llama-server provider and default model, low thinking, the Claude skills directory `~/.claude/skills`, and its packages, among them the Plannotator extension.

#### Scenario: Shared skills

- **Given** a skill in `~/.claude/skills`
- **When** pi starts
- **Then** the skill is available in pi

### Requirement: Plannotator in remote mode

The system SHALL set `PLANNOTATOR_REMOTE=1` and `PLANNOTATOR_PORT=19432-19443` in every interactive zsh, so Plannotator sessions started from it, or from programs it starts, each serve on the first free port in that range without opening a local browser. A value of either variable already in the environment SHALL be kept.

#### Scenario: Default

- **Given** a new interactive zsh with neither variable in its environment, and no session open
- **When** `plannotator annotate` is run in it
- **Then** the session serves on port 19432 and prints its address instead of opening a browser

#### Scenario: Several reviews at once

- **Given** a session open on port 19432
- **When** `plannotator annotate` is run in another new zsh
- **Then** the second session serves on another port from 19433 to 19443 and prints its address, and the first stays open

#### Scenario: Overridden for one shell

- **Given** zsh started as `PLANNOTATOR_REMOTE=0 zsh`
- **When** the shell has loaded
- **Then** `PLANNOTATOR_REMOTE` is still `0`
