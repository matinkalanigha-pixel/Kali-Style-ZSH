# Kali-Style-ZSH

A lightweight, Kali-inspired Zsh configuration for Linux. It adds a clean two-line prompt, useful aliases, convenient history settings, and optional support for popular Zsh plugins.

Kali-Style-ZSH is designed to be simple, easy to customize, and reversible: the installer backs up your existing `~/.zshrc`, and the uninstaller can restore it.

## Prompt preview

The prompt displays your username and hostname on the first line, followed by the current directory. The second line is where you enter commands.

![Illustration of the two-line prompt, with the username, hostname, current directory, and command-entry line identified](assets/prompt-preview.svg)

> **Disclaimer:** This is an independent community project inspired by Kali Linux's terminal prompt style. It is not affiliated with, sponsored by, or endorsed by Offensive Security or the Kali Linux project.

## Features

- Two-line, Kali-inspired prompt showing your username, hostname, and current directory
- Green, blue, and white prompt colors
- Useful aliases: `ll`, `la`, and colorized `ls` / `grep`
- Zsh history configuration
- Optional integration with `zsh-autosuggestions`
- Optional integration with `zsh-syntax-highlighting`
- Automatic backup of an existing `~/.zshrc` before installation
- Uninstaller with a confirmation step before restoring the backup
- Warning if `~/.zshrc` has been edited after installation
- No `sudo`, cloud service, or package installation required by the installer

## Supported systems

Kali-Style-ZSH targets **Linux distributions that provide Zsh**. It should be usable on distributions such as:

- Debian
- Ubuntu and Ubuntu-based distributions (for example Linux Mint and Pop!_OS)
- Fedora
- Arch Linux and Arch-based distributions (for example Manjaro)
- openSUSE

These are intended compatibility targets, not a claim that every distribution and release has been tested. The core prompt and aliases use Zsh features and standard command-line tools. Optional plugin loading checks common package-manager locations and the Oh My Zsh custom plugin directory.

**Requirement:** Zsh must already be installed. The installer does not install Zsh or other packages. Install it using your distribution's package manager if needed.

## Requirements

- Linux
- Zsh
- `bash` to run the installer and uninstaller

Optional (not required):

- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

If the optional plugins are not installed, the configuration still works; their extra features simply remain unavailable.

## Installation

1. Download or clone this repository.
2. Open a terminal in the project directory.
3. Make the scripts executable and run the installer:

```bash
chmod +x install.sh uninstall.sh
./install.sh
```

The installer saves an existing `~/.zshrc` in:

```text
${XDG_STATE_HOME:-$HOME/.local/state}/kali-style-zsh/backups/
```

If `XDG_STATE_HOME` is not set, this resolves to `~/.local/state/kali-style-zsh/backups/`.

If the project is already installed, the installer asks before replacing the active configuration. It does not overwrite the original backup record.

Start a new Zsh session, or run:

```bash
exec zsh
```

## Restore your previous configuration / uninstall

From the project directory, run:

```bash
./uninstall.sh
```

The uninstaller restores the backup created before installation. If `~/.zshrc` has changed since installation, it warns you and asks for confirmation before replacing it.

The backup is kept after uninstalling. If no `~/.zshrc` existed before installation, the uninstaller asks before removing the configuration created by this project.

## Manual backup

You can make an additional backup yourself:

```bash
cp -p ~/.zshrc ~/.zshrc.manual-backup
```

Keep your backup until you have confirmed that your original setup has been restored.

## Customization

Edit the project's `.zshrc` before running `install.sh`. The installer copies that file to `~/.zshrc`.

You can customize the prompt colors, prompt layout, aliases, and history settings to suit your terminal.

## What the installer changes

The installer is intentionally limited:

- Replaces the user's `~/.zshrc` after saving a backup
- Stores its installation record and backup under `${XDG_STATE_HOME:-$HOME/.local/state}/kali-style-zsh/`

It does not use `sudo`, modify system-wide configuration, install packages, or change other users' files.

Review shell scripts before running them, especially when downloading software from the internet.

## Project status and testing

The initial release includes a simulated installation / restoration test using a temporary home directory. This checks backup creation, cancellation, and restoration logic. It is not a substitute for testing on every listed distribution.

If you find a distribution-specific issue, please open an issue with your distribution name, version, Zsh version, and the relevant error output. Remove personal information before posting logs.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
