# mise for runtime versions

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-09-01                                       |
| Change        | none (recorded at onboarding from commit `2f0f26e`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

asdf and mise were both installed. asdf owned the global node and ruby versions through its shims while mise had no tools configured. mise had been switched off in 2025-02 and brought back in 2026-04.

## Decision

mise manages language runtimes. Global versions are pinned in `~/.config/mise/config.toml` (bun, node, ruby). mise is installed to `~/bin/mise` and activated by its antidote plugin. A `run_once_after_` script installs the pinned tools on a fresh machine, after the config is written.

- `MISE_OVERRIDE_TOOL_VERSIONS_FILENAMES=none`, so `.tool-versions` files are ignored in favour of mise's own config.
- pnpm comes from corepack (`node.corepack = true`), with its global directory at `~/.local/share/pnpm`.
- `all_compile = false`, so NixOS uses precompiled binaries through nix-ld instead of building from source.

## Alternatives Considered

- **asdf:** replaced. Its entry points (`.asdfrc`, `.tool-versions`, the asdf plugin) are deleted through `.chezmoiremove`.

## Consequences

A project pins its runtimes in a mise config, not `.tool-versions`. Scripts that run before mise is activated (such as the herdr plugin installer) call `~/bin/mise` directly.
