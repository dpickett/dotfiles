# Machine bootstrap

Installs the packages, runtimes and tools a fresh machine needs when the repository is first applied.

Bootstrap is the `run_once_` scripts chezmoi runs during `chezmoi apply`: one at the root for base packages, one per antidote plugin that needs a tool, and `run_once_after_` scripts that depend on files applied earlier in the same run. Package selection is shared through `install_packages` in `~/.local/lib/chezmoi/utils.sh`.

## Requirements

### Requirement: Package manager by platform

The system SHALL install Linux packages through the platform's own package manager, chosen at install time: a nix profile on NixOS, then pacman, apt-get, dnf or zypper, whichever is found first. On macOS it SHALL use Homebrew.

#### Scenario: Arch Linux

- **Given** a machine with pacman and no `/etc/NIXOS`
- **When** a bootstrap script installs `neovim`
- **Then** it runs `pacman -S --needed --noconfirm neovim` through `sudo`

#### Scenario: Unsupported Linux

- **Given** a Linux machine with none of the supported package managers
- **When** a bootstrap script installs a package
- **Then** the install fails with a message naming the package managers it tried

### Requirement: NixOS skips what the system provides

On NixOS, the system SHALL add a package to the user's nix profile only when its binary is not already on PATH. It SHALL map package names that differ in nixpkgs (`github-cli` to `gh`, `neovim` to `nvim`, `awscli2` to `aws`, `session-manager-plugin` to `ssm-session-manager-plugin`).

#### Scenario: Provided by the system flake

- **Given** NixOS with `gh` already on PATH
- **When** a bootstrap script installs `github-cli`
- **Then** it reports that `gh` is already available and adds nothing to the nix profile

### Requirement: Base setup

On first apply the system SHALL install git, curl and wget on Linux. On macOS it SHALL install the Brewfile's command-line tools and casks. On both it SHALL clone antidote to `~/.antidote` if absent.

#### Scenario: Fresh macOS machine

- **Given** a Mac with Homebrew and no antidote
- **When** the repository is applied for the first time
- **Then** the Brewfile's tools and casks are installed and `~/.antidote` exists

### Requirement: Shell plugin tools

The system SHALL install the command-line tool behind each antidote plugin that needs one: fzf, gh, gum, sesh, starship, Neovim, uv, mise, zoxide, Go, lazydocker, tmux with tpm, the AWS CLI and the Google Cloud SDK. A tool that is already installed where its script looks SHALL not be installed again.

#### Scenario: Google Cloud SDK already present

- **Given** `~/google-cloud-sdk/bin/gcloud` exists
- **When** the gcloud install script runs
- **Then** it reports the existing install and exits without downloading

### Requirement: Pinned runtimes

After `~/.config/mise/config.toml` is applied, the system SHALL install the runtimes it pins with mise, enable pnpm through corepack, and set pnpm's global directory and binary directory to `~/.local/share/pnpm`.

#### Scenario: Fresh machine

- **Given** mise at `~/bin/mise` and no runtimes installed
- **When** the repository is applied
- **Then** the pinned bun, node and ruby are installed, and `pnpm` is available with its global packages under `~/.local/share/pnpm`

### Requirement: Optional tooling never fails the apply

When an optional tool's prerequisites are missing, its install script SHALL print what is missing and how to finish by hand, and SHALL exit successfully so the rest of the apply continues. This applies to herdr-annotate, which needs herdr 0.8.0 or later and bun.

#### Scenario: bun missing

- **Given** herdr is installed and neither bun nor mise can provide bun
- **When** the herdr plugin script runs
- **Then** it prints that herdr-annotate needs bun, with the command to install the plugin later, and exits 0

#### Scenario: herdr too old

- **Given** herdr 0.7.5 is installed
- **When** the herdr plugin script runs
- **Then** it prints that 0.8.0 is needed and to run `herdr update`, and exits 0
