# Partial management of files apps also write

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2023-11-22                                       |
| Change        | none (recorded at onboarding from commit `30c054e`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

Some configuration files are written by the applications that read them as well as by this repository. git records credentials helpers and user settings in `~/.gitconfig`. Claude Code writes the model, enabled plugins and auto-mode settings into `~/.claude/settings.json`. If chezmoi managed either as a whole file, every `chezmoi apply` would overwrite what the application wrote.

## Decision

For a file an application also writes, this repository manages only the keys it owns, with a `modify_` template that reads the current file and sets those keys:

- `modify_dot_gitconfig` sets `include.path` to `~/.antidote_plugins/gitconfig/gitconfig_base.ini`, where the shared git settings live.
- `dot_claude/modify_settings.json` sets `statusLine` and nothing else.

State that only the machine writes is not managed at all and is listed in `.chezmoiignore`. Files the repository used to manage and has retired are listed in `.chezmoiremove`.

## Alternatives Considered

- **Managing the whole file:** overwrites application state on every apply. The Claude Code settings commit (`dc9bbcf`, 2026-09-01) restated this when it promoted the status line to user level.

## Consequences

- Shared git settings are edited in `gitconfig_base.ini`, not `~/.gitconfig`.
- A key the application writes and this repository also sets is reset on each apply.
- A `modify_` template must handle an empty or missing input file.
