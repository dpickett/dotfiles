# Lua configuration for Hyprland

| Status        | accepted                                         |
| :------------ | :----------------------------------------------- |
| Date          | 2026-08-23                                       |
| Change        | none (recorded at onboarding from commit `2ec0361`) |
| Supersedes    |                                                  |
| Superseded by |                                                  |

## Context

Hyprland 0.55 deprecated hyprlang in favour of a Lua configuration, and 0.56 loads `~/.config/hypr/hyprland.lua` in preference to `hyprland.conf`. Under the Lua configuration manager `hyprctl keyword` is gone, and `hyprctl dispatch` takes a Lua expression.

## Decision

Hyprland is configured in Lua: `hyprland.lua.tmpl`, `application_bindings.lua.tmpl` and `lid-switch.lua`. Scripts and hypridle drive Hyprland with `hyprctl dispatch` and `hyprctl eval` using `hl.*` calls. `.luarc.json` points LuaLS at the stubs Hyprland ships.

## Alternatives Considered

- **hyprlang `.conf` files:** replaced. `.chezmoiremove` deletes the applied copies.

## Consequences

- hyprmoncfg 1.13 or later is needed, because it writes `monitors.lua` when `hyprland.lua` is the active config. `monitors` is loaded with `pcall`, so it may be absent.
- Hyprland versions before 0.55 cannot read this configuration.
