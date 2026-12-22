# pi without the permission-system extension

| Status        | accepted   |
| :------------ | :--------- |
| Date          | 2026-12-22 |
| Change        | none       |
| Supersedes    |            |
| Superseded by |            |

## Context

pi loaded `@gotgenes/pi-permission-system`, an extension that decides which tools the agent may run and asks before others. Limiting what an agent can reach is better done outside the agent, by a sandbox that confines its processes whichever harness runs them, than by an extension inside one harness.

## Decision

pi no longer loads `pi-permission-system`. Confinement of agents moves to the nono sandbox, which will be configured as part of the machine's move to a Nix configuration.

## Alternatives Considered

- **Keeping the extension:** none other was recorded. The gap until nono is configured is accepted (see Consequences).

## Consequences

- **No gate in the meantime.** Until nono is configured, pi runs tools without asking and without a sandbox around it.
- **One mechanism for every agent.** Once configured, nono applies to pi and to any other agent started inside it, instead of a per-harness extension.
- The sandbox configuration will live with the Nix configuration, not in this repository.
