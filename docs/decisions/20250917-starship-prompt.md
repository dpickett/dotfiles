# Starship for the shell prompt

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2025-09-17                                       |
| Change        | none (recorded at onboarding from commit `75ad458`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

The zsh prompt was Powerlevel10k. The setup was being generalised to run on Arch Linux as well as macOS.

## Decision

The prompt is starship, initialised by `.zshrc` (`eval "$(starship init zsh)"`), styled by `~/.config/starship.toml` in Catppuccin Macchiato.

## Alternatives Considered

- **Powerlevel10k:** replaced; its configuration and references were removed.

## Consequences

The prompt is configured in one TOML file, independent of the shell's plugin manager. Starship must be installed for the prompt to render.
