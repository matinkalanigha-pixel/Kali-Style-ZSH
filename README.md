# Kali-Style-ZSH

A Kali Linux-inspired Zsh configuration for Linux systems.

Kali-Style-ZSH provides a clean, colorful, two-line terminal prompt and useful shell customizations without installing Kali Linux or changing your operating system.

> **Note:** This project only customizes your Zsh shell. It does not install Kali Linux or replace your Linux distribution.

## Features

- Two-line terminal prompt inspired by Kali Linux.
- Displays username, hostname, and current directory.
- Useful aliases such as `ll` and `la`.
- Configured command history.
- Optional support for Zsh autosuggestions and syntax highlighting.
- Automatic backup of the existing `.zshrc`.
- Uninstaller to restore the previous configuration.
- No root privileges required.

## Preview

![Kali-Style-ZSH Terminal Preview](assets/prompt-preview.svg)

## Requirements

- Linux
- Zsh
- Bash
- Git

The installer does not automatically install missing dependencies.

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/matinkalanigha-pixel/Kali-Style-ZSH.git
```

### 2. Enter the project directory

```bash
cd Kali-Style-ZSH
```

### 3. Check dependencies

```bash
zsh --version
bash --version
git --version
```

### 4. Make the scripts executable

```bash
chmod +x install.sh uninstall.sh
```

### 5. Run the installer

```bash
./install.sh
```

### 6. Start Zsh

```bash
exec zsh
```

Your new configuration should now be active.

## Project Structure

```text
Kali-Style-ZSH/
├── .zshrc
├── install.sh
├── uninstall.sh
├── assets/
│   └── prompt-preview.svg
├── README.md
└── LICENSE
```

| File | Description |
|---|---|
| `.zshrc` | Main Zsh configuration |
| `install.sh` | Installs the configuration and creates a backup |
| `uninstall.sh` | Removes the configuration and restores the previous one |
| `assets/prompt-preview.svg` | Terminal prompt preview |
| `LICENSE` | MIT License |

## Backup and Restoration

Before installing the new configuration, the installer creates a backup of the existing `.zshrc`.

Backups are stored in:

```text
${XDG_STATE_HOME:-$HOME/.local/state}/kali-style-zsh/backups/
```

To remove the configuration and restore your previous one, run:

```bash
./uninstall.sh
```

You can also create a manual backup before installation:

```bash
cp -p ~/.zshrc ~/.zshrc.manual-backup
```

## Configuration

The main configuration is stored in `.zshrc`.

You can edit this file to customize:

- Prompt appearance
- Aliases
- Command history
- Shell options
- Optional plugins

The following plugins are supported optionally:

- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

The basic configuration does not depend on these plugins.

## Linux Distribution Compatibility

The project primarily targets Linux distributions.

| Distribution | Compatibility Target |
|---|---|
| Kali Linux | Debian-based |
| Debian | Debian-based |
| Ubuntu | Debian-based |
| Linux Mint | Ubuntu/Debian-based |
| Fedora | RPM-based |
| Arch Linux | Arch-based |
| Manjaro | Arch-based |
| openSUSE | RPM-based |

Kali-Style-ZSH is designed to work across Linux distributions that support Zsh.

The core configuration is generally distribution-independent. However, installation steps, available packages, file paths, or certain configuration details may need adjustments depending on the distribution.

The project has not been tested on every Linux distribution, so compatibility may vary.

If you successfully use the project on a distribution that has not been tested, compatibility reports and contributions are welcome.

## Security and Scope

Kali-Style-ZSH is designed to modify only the user's shell configuration.

- Does not require root privileges.
- Does not modify system-wide configuration.
- Does not automatically install packages.
- Does not download or execute remote scripts during installation.
- Creates a backup before replacing the existing configuration.
- Includes an uninstaller for restoration.

Always review shell scripts before executing them.

## Testing and Project Status

The installation and restoration workflow includes simulated testing in a temporary home directory.

These tests cover backup creation, cancellation, and restoration behavior.

However, compatibility across all Linux distributions and releases has not been fully verified.

## Troubleshooting

### Zsh is not installed

Install Zsh using your distribution's package manager, then run the installer again.

### Permission denied

Run:

```bash
chmod +x install.sh uninstall.sh
```

### Configuration changes are not visible

Start a new Zsh session:

```bash
exec zsh
```

### Optional plugins are missing

Optional plugins are not required for the basic configuration. Install them separately if you want their additional features.

## Contributing

Contributions, bug reports, and compatibility reports are welcome.

1. Fork the repository.
2. Create a new branch.
3. Make your changes.
4. Test your changes.
5. Submit a Pull Request.

Example:

```bash
git checkout -b feature/your-feature
```

When reporting compatibility issues, include your Linux distribution and version.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

## Attribution

If you use, modify, or redistribute significant parts of this project, please preserve the original copyright and license notices.

Repository: https://github.com/matinkalanigha-pixel/Kali-Style-ZSH

Credits and attribution are appreciated.

## Author

**Matin Kalanigha**

- GitHub: https://github.com/matinkalanigha-pixel
- Repository: https://github.com/matinkalanigha-pixel/Kali-Style-ZSH

---

Kali-Style-ZSH is an independent community project and is not affiliated with or endorsed by Offensive Security or the Kali Linux project.
