# herdr workspaces from manifests

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-08-13                                       |
| Change        | none (recorded at onboarding from commit `3290c4f`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

Projects ran as one tmux session each, created by a collection of zsh scripts (`~/tmux-scripts`) that also started every project's servers, and were switched between with sesh. That kept every dev process running whether it was needed or not, and gave agent panes no special treatment.

## Decision

Project work happens in one herdr session, where each project is a workspace summoned on demand.

- A project is described by TOML manifests read by `herdr-ws`. Eager `[[tab]]`s are created when the workspace comes up. Lazy `[[service]]`s are started only when asked for.
- A personal manifest, in the private manifests repository, says where a project lives and how it is laid out. A manifest checked into the project at `.herdr/workspace.toml` says what the project runs. Its `tab` and `service` lists take precedence over the personal one.
- Workspaces are summoned and services started from gum pickers bound to herdr popup keys.

## Alternatives Considered

- **tmux, a session per project, from `~/tmux-scripts`:** replaced by herdr. The migration is complete.
- **sesh to switch tmux sessions:** replaced along with tmux. It had itself replaced t-smart-tmux-session-manager in 2025-03.

## Consequences

- Services cost nothing until they are started.
- A project with only a checked-in manifest cannot be summoned, because it has no `cwd`. It can still be adopted into a workspace herdr created, such as a worktree.
- tmux, tpm, tmux-powerline and sesh are still installed and configured by this repository, though no project uses them.
