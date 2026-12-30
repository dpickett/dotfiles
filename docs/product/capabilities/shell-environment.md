# Shell environment

Gives every terminal the same zsh, with plugins, prompt, aliases and PATH, and a terminal that survives dropped SSH connections.

`.zshrc` loads antidote with the plugins listed in `~/.zsh_plugins.txt`: oh-my-zsh's library and git plugin, zsh-vi-mode, zsh-syntax-highlighting, wd, and the local plugins under `~/.antidote_plugins`. It then sets the prompt, sources `~/.aliases`, the machine-local `~/.custom.zsh` and every `~/.zsh/*.zsh`.

## Requirements

### Requirement: Plugins and prompt

The system SHALL start every interactive zsh with the antidote plugins listed in `~/.zsh_plugins.txt` loaded and the starship prompt initialised.

#### Scenario: New terminal

- **Given** the repository is applied and its tools installed
- **When** a new interactive zsh starts
- **Then** vi-mode editing, syntax highlighting, zoxide, mise's activated runtimes and the starship prompt are all available

### Requirement: Machine-local additions

The system SHALL source `~/.custom.zsh` when it exists, so that a machine can add configuration that is not committed.

#### Scenario: Machine-local file present

- **Given** `~/.custom.zsh` exports a variable
- **When** a new interactive zsh starts
- **Then** the variable is set

### Requirement: Browser by machine

The system SHALL set `BROWSER` to `vivaldi-stable` when that binary exists when the repository is applied, and to `vivaldi` otherwise.

#### Scenario: nixpkgs naming

- **Given** a NixOS machine whose Vivaldi binary is `vivaldi`
- **When** the repository is applied and a shell starts
- **Then** `BROWSER` is `vivaldi`

### Requirement: Terminal restored after SSH

The system SHALL restore the local terminal after every `ssh` command returns, however the session ended. It SHALL reset the kitty keyboard protocol, alternate screen, bracketed paste, mouse reporting, cursor-key and keypad modes, autowrap, cursor visibility, scroll region and colours. It SHALL return ssh's exit status.

#### Scenario: Connection drops inside nvim

- **Given** an SSH session running nvim with the kitty keyboard protocol on
- **When** the connection drops and ssh exits
- **Then** keys typed at the local prompt arrive as characters, not escape sequences, and the shell sees ssh's non-zero status

### Requirement: Dead connections end

The system SHALL configure SSH to probe every host every 15 seconds and to disconnect after 3 unanswered probes.

#### Scenario: Network lost

- **Given** an open SSH session
- **When** the network goes away
- **Then** ssh exits within about 45 seconds, and the terminal is restored

### Requirement: Host-specific SSH settings stay local

The system SHALL read SSH settings for particular hosts from `~/.ssh/config.local` when it exists, and those settings SHALL win over the shared ones. chezmoi SHALL NOT manage that file.

#### Scenario: Forwarding ports to one host

- **Given** a `~/.ssh/config.local` that forwards a port for the host `example`
- **When** the user runs `ssh example`
- **Then** the port is forwarded, and connections to other hosts forward nothing

#### Scenario: No local file

- **Given** a machine without `~/.ssh/config.local`
- **When** the user runs `ssh`
- **Then** it connects with the shared settings and prints no error

### Requirement: Terminal escape hatch

The system SHALL bind `ctrl+shift+r` in Ghostty to Ghostty's terminal reset, which works even when typed keys no longer reach the shell. Ghostty SHALL install its terminfo on remote hosts it connects to with ssh.

#### Scenario: Already wedged terminal

- **Given** a Ghostty window left in an encoded keyboard mode
- **When** the user presses `ctrl+shift+r`
- **Then** the terminal is reset and typing works again
