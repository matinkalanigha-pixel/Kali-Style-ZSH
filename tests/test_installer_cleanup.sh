#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TEMP_ROOT="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_ROOT"' EXIT
HOME_DIR="$TEMP_ROOT/home"
BIN_DIR="$TEMP_ROOT/bin"
mkdir -p "$HOME_DIR" "$BIN_DIR"

cat > "$BIN_DIR/zsh" <<'STUB'
#!/usr/bin/env bash
exit 0
STUB
cat > "$BIN_DIR/cp" <<'STUB'
#!/usr/bin/env bash
exit 73
STUB
chmod +x "$BIN_DIR/zsh" "$BIN_DIR/cp"

if HOME="$HOME_DIR" PATH="$BIN_DIR:$PATH" bash "$ROOT_DIR/install.sh" >/dev/null 2>&1; then
    echo "Expected the simulated copy failure, but installer succeeded." >&2
    exit 1
fi

shopt -s nullglob
leftovers=("$HOME_DIR"/.zshrc.kali-style.*)
if ((${#leftovers[@]})); then
    printf 'Temporary installer files were left behind:\n' >&2
    printf '  %s\n' "${leftovers[@]}" >&2
    exit 1
fi
echo "Installer temporary-file cleanup test passed."
