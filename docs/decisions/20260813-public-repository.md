# Public repository

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-08-13                                       |
| Change        | none (recorded at onboarding from commit `3290c4f`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

The repository is public on GitHub. It configures machines used for client work, whose project names, hosts and paths are confidential.

## Decision

Nothing host-specific, client-specific or secret is committed. Configuration that needs such data reads it from a file outside the repository, which chezmoi is told to ignore:

- herdr project manifests live in a separate private repository cloned into `~/.config/herdr/workspaces` (ignored in `.chezmoiignore`);
- `~/.custom.zsh` is sourced by `.zshrc` when present and is not managed;
- `~/.ssh/config` carries only settings for `Host *`.

## Alternatives Considered

- **chezmoi encryption for private files:** ruled out for herdr manifests because encrypted source file names (`encrypted_<name>.toml.age`) still show the client name.

## Consequences

Every new file is checked for host and client names before it is committed. Machine-local state is ignored as well, so that a tool writing to a managed directory cannot leak into the repository. Nothing enforces this rule automatically.
