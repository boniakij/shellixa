#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="$SCRIPT_DIR/.venv"
PYTHON_BIN="${PYTHON_BIN:-python3}"
APP_NAME="Shellixa"
LAUNCHER_PATH="$HOME/.local/bin/shellixa"
DESKTOP_PATH="$HOME/.local/share/applications/shellixa.desktop"

require_command() {
    if ! command -v "$1" >/dev/null 2>&1; then
        echo "Error: required command '$1' was not found." >&2
        exit 1
    fi
}

echo "==> Installing $APP_NAME for Linux"

if [[ "$(uname -s)" != "Linux" ]]; then
    echo "Error: this installer only supports Linux." >&2
    exit 1
fi

require_command "$PYTHON_BIN"

mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/.local/share/applications"

if [[ ! -d "$VENV_DIR" ]]; then
    echo "==> Creating virtual environment at $VENV_DIR"
    "$PYTHON_BIN" -m venv "$VENV_DIR"
fi

echo "==> Upgrading pip"
"$VENV_DIR/bin/python" -m pip install --upgrade pip

echo "==> Installing Python dependencies"
"$VENV_DIR/bin/pip" install -r "$SCRIPT_DIR/requirements.txt"

echo "==> Creating launcher at $LAUNCHER_PATH"
cat > "$LAUNCHER_PATH" <<EOF
#!/usr/bin/env bash
exec "$VENV_DIR/bin/python" "$SCRIPT_DIR/main.py" "\$@"
EOF
chmod +x "$LAUNCHER_PATH"

echo "==> Creating desktop entry at $DESKTOP_PATH"
cat > "$DESKTOP_PATH" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Shellixa
Comment=Modern SSH workstation for Linux
Exec=$LAUNCHER_PATH
Terminal=false
Categories=Network;Utility;System;
StartupNotify=true
EOF

echo
echo "Installation complete."
echo "Run Shellixa with: $LAUNCHER_PATH"
echo "Or start it from your desktop environment application menu."