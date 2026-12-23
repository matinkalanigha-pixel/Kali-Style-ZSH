#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="$PROJECT_DIR/.zshrc"
TARGET_FILE="$HOME/.zshrc"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-style-zsh"
BACKUP_DIR="$STATE_DIR/backups"
STATE_FILE="$STATE_DIR/install-state"
INSTALLED_FILE="$STATE_DIR/installed.zshrc"

die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
say() { printf '%s\n' "$*"; }

[[ -f "$SOURCE_FILE" ]] || die "Project .zshrc is missing."
command -v zsh >/dev/null 2>&1 || die "Zsh is not installed. Install Zsh first, then rerun this script."

mkdir -p "$BACKUP_DIR"
chmod 700 "$STATE_DIR" "$BACKUP_DIR"

if [[ -f "$STATE_FILE" ]]; then
    say "Kali-Style-ZSH already has installation state."
    say "The original backup will not be overwritten."
    read -r -p "Replace the active ~/.zshrc with this project version? [y/N] " answer
    [[ "$answer" =~ ^[Yy]$ ]] || { say "No changes made."; exit 0; }
else
    BACKUP_PATH=""
    HAD_ZSHRC=0
    if [[ -e "$TARGET_FILE" ]]; then
        HAD_ZSHRC=1
        timestamp="$(date +%Y%m%d-%H%M%S)"
        BACKUP_PATH="$BACKUP_DIR/zshrc-before-install-$timestamp"
        cp -p -- "$TARGET_FILE" "$BACKUP_PATH"
        say "Backup created: $BACKUP_PATH"
    fi
    {
        printf 'HAD_ZSHRC=%q\n' "$HAD_ZSHRC"
        printf 'BACKUP_PATH=%q\n' "$BACKUP_PATH"
    } > "$STATE_FILE"
    chmod 600 "$STATE_FILE"
fi

tmp_file="$(mktemp "$HOME/.zshrc.kali-style.XXXXXX")"
cleanup_tmp_file() {
    if [[ -n "${tmp_file:-}" ]]; then
        rm -f -- "$tmp_file"
    fi
}
trap cleanup_tmp_file EXIT
cp -- "$SOURCE_FILE" "$tmp_file"
chmod 600 "$tmp_file"
mv -f -- "$tmp_file" "$TARGET_FILE"
cp -- "$SOURCE_FILE" "$INSTALLED_FILE"
chmod 600 "$INSTALLED_FILE"

say "Kali-Style-ZSH installed successfully."
say "Open a new Zsh session or run: exec zsh"
say "To restore the previous configuration, run: ./uninstall.sh"
