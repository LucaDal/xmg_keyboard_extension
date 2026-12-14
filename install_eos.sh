#!/usr/bin/bash
set -e
set -x

SCRIPT_DIR="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

INSTALL_DIR="$SCRIPT_DIR"
VENV_DIR="$INSTALL_DIR/ste_env"
PYTHON="$VENV_DIR/bin/python"

cd "$INSTALL_DIR"

####################################################
echo "1. Install system dependencies"

sudo pacman -S --needed python python-pip

bash "$INSTALL_DIR/requirements_pacman.sh"

####################################################
echo "2. Create virtual environment"

python -m venv "$VENV_DIR"

echo "*" > "$VENV_DIR/.gitignore"

"$PYTHON" -m pip install --upgrade pip wheel

####################################################
echo "3. Install Python dependencies"

# Fix ite8291r3-ctl compatibility
sed -i -E \
    's/^ite8291r3[-_]ctl.*$/ite8291r3-ctl==0.3/' \
    "$INSTALL_DIR/requirements_pip.txt"

"$PYTHON" -m pip install -r "$INSTALL_DIR/requirements_pip.txt"

####################################################
echo "4. Create desktop entry"

chmod +x "$INSTALL_DIR/start.sh"

cat > "$INSTALL_DIR/system_tray_extensions.desktop" << END
[Desktop Entry]
Type=Application
Exec=/usr/bin/bash "$INSTALL_DIR/start.sh"
Path=$INSTALL_DIR
Icon=$INSTALL_DIR/icon_full.png
Hidden=false
NoDisplay=false
Terminal=false
Name=System Tray Extensions
GenericName=STE
Categories=Utility;
END

####################################################
echo "5. Add desktop entry to the Application Menu"

mkdir -p "$HOME/.local/share/applications"

cp "$INSTALL_DIR/system_tray_extensions.desktop" \
    "$HOME/.local/share/applications/"

####################################################
echo "6. Enable application autostart"

mkdir -p "$HOME/.config/autostart"

cp "$INSTALL_DIR/system_tray_extensions.desktop" \
    "$HOME/.config/autostart/"

####################################################
echo "Installation completed successfully"
