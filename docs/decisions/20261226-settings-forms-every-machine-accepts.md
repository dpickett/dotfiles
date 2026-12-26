# Settings forms every machine accepts

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-12-26                                       |
| Change        | none (direct change)                             |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

This repository is applied to several machines, and they do not upgrade in lockstep. An application's newest configuration syntax is therefore not safe to use here the day it ships: a machine still running an older build reads the same source file.

Claude Code 2.1.281 added `"attribution": false` as a one-word way to hide every byline it writes. The repository adopted it immediately. On a machine running 2.1.278 the boolean fails settings validation, the key is ignored, and Claude Code falls back to its default byline — the opposite of the policy `AGENTS.md` states, and it fails silently, as a warning at startup rather than a broken apply. Claude Code's own release note anticipated this: it advises keeping the longer object form in files shared across versions.

## Decision

For a setting an application reads, this repository uses the oldest syntax that expresses the intent, not the newest that expresses it most briefly. A newer, terser form is adopted once the machines it would break have been upgraded.

Concretely, `dot_claude/modify_settings.json` sets `attribution` as an object — an empty `commit`, an empty `pr` and `sessionUrl` false — rather than the boolean. The object's keys have been accepted since 2.0.62, and `sessionUrl` since 2.1.183.

## Alternatives Considered

- **The boolean `attribution` false:** one value instead of three, and it covers any byline Claude Code adds later without an edit here. Rejected because it breaks on every machine older than 2.1.281, and breaks by quietly restoring the default byline rather than by failing the apply.
- **Pinning every machine to 2.1.281 or newer:** makes the terse form safe, but couples a dotfiles change to a fleet upgrade and would have to be repeated for the next setting. The repository does not manage Claude Code's version.

## Consequences

- A byline Claude Code adds in some later version is not hidden until a key for it is added here; the boolean would have covered it automatically.
- The three keys restate what one word said, so the template is more verbose than it needs to be on an up-to-date machine.
- Version floors for a setting are worth recording in the capability spec, so a future reader can tell when a terser form has become safe.
