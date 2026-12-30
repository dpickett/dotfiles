# Plannotator in remote mode on a range of ports

| Status        | accepted                         |
| :------------ | :------------------------------- |
| Date          | 2026-12-29                       |
| Change        | none                             |
| Supersedes    | 20261218-plannotator-remote-mode |
| Superseded by |                                  |

## Context

Plannotator reviews are opened from a different machine from the one running them, through forwarded ports. Remote mode made that work by serving on one fixed port, 19432, which allowed one session per machine: a second failed to start until the first closed. Several agents now run at once, and their reviews are open at the same time.

Each Plannotator session is its own short-lived server, so each needs its own port. A single server for every session was proposed upstream and closed as not planned (backnotprop/plannotator#899).

## Decision

Every interactive zsh exports `PLANNOTATOR_REMOTE=1` and `PLANNOTATOR_PORT=19432-19443` from `~/.zsh/plannotator.zsh`, each unless the environment already sets it. A session takes the first free port in the range and prints its address instead of opening a browser.

The machine the reviews are opened from forwards all 12 ports in its own SSH configuration, once. Those entries name a host, so they are not kept in this repository (see [the public repository decision](20260813-public-repository.md)): they go in `~/.ssh/config.local`, which the managed `~/.ssh/config` includes and chezmoi ignores.

## Alternatives Considered

- **One fixed port:** the previous decision. It allows one session at a time.
- **Opening the ports in the host's firewall:** the review page has no authentication, so anyone on the network could open it.
- **`--tailscale`:** needs Tailscale on both ends, and automatic plan reviews do not use it.
- **`--cloudflare-access`:** gives every session one address, but reviews pass through Cloudflare and it is requested for each review.
- **A local hub that proxies to the open sessions:** one port to forward, but a service to maintain, and Plannotator would still print the address of the session's own port.

## Consequences

- **Twelve sessions per machine.** A thirteenth fails to start until one closes, or until it is given another port with `PLANNOTATOR_PORT`.
- **The range is a contract with every client.** Changing it here means changing the forwards on each machine that reviews are opened from.
- **Reachable on the network.** In remote mode the server listens on all interfaces. While a session runs, anyone who can reach this machine on its port can open the review page, so the host's firewall must keep the range closed.
- **Only shell-started processes get it.** Programs launched outside an interactive zsh (Hyprland binds, systemd units, desktop launchers) don't get the variables.
- `PLANNOTATOR_REMOTE=0` in the environment, or in `~/.custom.zsh`, restores local mode on one machine. Sessions still use the range unless `PLANNOTATOR_PORT` is set too.
