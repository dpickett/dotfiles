# Agent guidance

This is a public [chezmoi](https://chezmoi.io) dotfiles repository. Source files
use chezmoi naming (`dot_` → `.`, `executable_` → sets +x, `private_`, etc.);
edit the source under this directory, not the applied files in `$HOME`.

## Commits

Do not credit the harness or assistant in commit messages. No `Co-Authored-By`
trailer for the agent and no "Generated with…" lines — commits should read as the
author's own work.

## Documentation

This repository follows the Delta Documentation Standard (version 0.6).

- **Read first:** `docs/product/overview.md` and `docs/architecture/overview.md`. Capability specs are in `docs/product/capabilities/`. These describe the system as it is now.
- **Decisions** are in `docs/decisions/`. `accepted` records are binding. `proposed` records are context, not rules. `superseded` records are history: follow the record that replaced them.
- **Changes** in progress are in `docs/changes/<id>/`. The archive (`docs/archive/`) is history and never describes the current system.
- **A PR updates the docs it makes untrue,** in the same PR: the capability specs, the architecture overview, and the change's `spec-changes.md` if the build departed from it. A PR with no behavior change says "No behavior change" in its description.
