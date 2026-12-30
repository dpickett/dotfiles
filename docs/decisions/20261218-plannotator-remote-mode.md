# Plannotator in remote mode by default

| Status        | superseded                      |
| :------------ | :------------------------------ |
| Date          | 2026-12-18                      |
| Change        | none                            |
| Supersedes    |                                 |
| Superseded by | 20261229-plannotator-port-range |

## Context

Plannotator reviews (plans, documents, agent replies) are opened from a different machine from the one running them, which reaches this one through a forwarded port. In local mode Plannotator picks a random port and opens a browser on the machine it runs on, so the review can't be reached. Remote mode was being set by hand on each call, and was forgotten.

## Decision

Every interactive zsh exports `PLANNOTATOR_REMOTE=1` from `~/.zsh/plannotator.zsh`, unless the environment already sets it. Plannotator then serves on the fixed port 19432 and prints its address instead of opening a browser.

## Alternatives Considered

- **Setting it on each call:** forgotten in practice, which left sessions unreachable.
- **`--tailscale`:** serves over the tailnet only. Ruled out for now because it needs tailscale and per-machine setup on both ends.
- **Leaving local mode as the default:** only works when reviewing on the same machine.

## Consequences

- **Reachable on the network.** In remote mode the server listens on all interfaces (`0.0.0.0:19432`). While a session runs, anyone who can reach this machine on that port can open the review page. Switching to `--tailscale` would bring this back to the tailnet only.
- **One session per machine.** Because the port is fixed, a second session fails to start until the first closes, or until it is given another port with `PLANNOTATOR_PORT`.
- **Only shell-started processes get it.** Programs launched outside an interactive zsh (Hyprland binds, systemd units, desktop launchers) don't get the variable.
- `PLANNOTATOR_REMOTE=0` in the environment, or in `~/.custom.zsh`, restores local mode on one machine.
