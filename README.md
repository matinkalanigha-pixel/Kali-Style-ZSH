# Kali-Style-ZSH

A lightweight, Kali-inspired Zsh configuration for Linux, featuring a two-line colored prompt, useful aliases, command history settings, and optional plugin support.

> This project is inspired by Kali's terminal style. It is an independent community configuration and is not affiliated with or endorsed by Kali Linux.

## Features

- Two-line prompt with username, hostname, and current directory
- Teal/green, blue, and white prompt colors
- Useful `ls`, `grep`, `ll`, and `la` aliases
- Zsh history settings
- Optional support for `zsh-autosuggestions`
- Optional support for `zsh-syntax-highlighting`
- Backup before installation
- Reversible installation with an uninstall script

## Requirements

- Linux
- Zsh

Optional plugins are detected if already installed. The installer does not install packages or change system package settings.

## Install

Clone or download this repository, then run:

```bash
cd Kali-Style-ZSH
chmod +x install.sh uninstall.sh
./install.sh
```

The installer backs up an existing `~/.zshrc` under:

```text
~/.local/state/kali-style-zsh/backups/
```

It does not overwrite an existing original backup record on reinstall. If the project is already installed, the installer asks before replacing the active configuration.

Start a new Zsh session, or run:

```bash
exec zsh
```

## Restore your previous configuration

From the project directory, run:

```bash
./uninstall.sh
```

If `~/.zshrc` has changed since installation, the uninstaller warns you and asks before replacing it with the original backup. The backup is kept after uninstalling.

If there was no `~/.zshrc` before installation, the uninstaller asks before removing the project-created file.

## Manual backup

You can make an additional backup at any time:

```bash
cp -p ~/.zshrc ~/.zshrc.manual-backup
```

## Customize

Edit the project's `.zshrc` before installation. The active configuration is copied to `~/.zshrc` by the installer.

## Safety notes

- Review shell scripts before running them.
- The installer changes only `~/.zshrc` and stores its state/backups under `~/.local/state/kali-style-zsh/`.
- It does not use `sudo`.
- It does not install software or modify system-wide configuration.
- Keep your backup until you have confirmed that your previous setup is restored.

## License

MIT. See [LICENSE](LICENSE).
