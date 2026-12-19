#!/usr/bin/env bash
set -Eeuo pipefail

STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-style-zsh"
STATE_FILE="$STATE_DIR/install-state"
INSTALLED_FILE="$STATE_DIR/installed.zshrc"
TARGET_FILE="$HOME/.zshrc"

die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
say() { printf '%s\n' "$*"; }

[[ -f "$STATE_FILE" ]] || die "No Kali-Style-ZSH installation record was found."

# State file is created by this project's installer and is user-owned.
# shellcheck disable=SC1090
source "$STATE_FILE"

if [[ -f "$TARGET_FILE" && -f "$INSTALLED_FILE" ]] && ! cmp -s -- "$TARGET_FILE" "$INSTALLED_FILE"; then
    say "Warning: ~/.zshrc has changed since Kali-Style-ZSH was installed."
    read -r -p "Restore the original backup anyway? This replaces the current ~/.zshrc. [y/N] " answer
    [[ "$answer" =~ ^[Yy]$ ]] || { say "Cancelled. No changes made."; exit 0; }
fi

if [[ "${HAD_ZSHRC:-0}" == "1" ]]; then
    [[ -n "${BACKUP_PATH:-}" && -f "$BACKUP_PATH" ]] || die "Original backup is missing; refusing to remove the current configuration."
    cp -p -- "$BACKUP_PATH" "$TARGET_FILE"
    say "Original Zsh configuration restored."
else
    read -r -p "There was no ~/.zshrc before installation. Remove the project configuration? [y/N] " answer
    [[ "$answer" =~ ^[Yy]$ ]] || { say "Cancelled. No changes made."; exit 0; }
    rm -f -- "$TARGET_FILE"
    say "Project configuration removed."
fi

rm -f -- "$STATE_FILE" "$INSTALLED_FILE"
say "Kali-Style-ZSH has been uninstalled."
say "Your backup file, if one was created, has been kept at: $STATE_DIR/backups"
