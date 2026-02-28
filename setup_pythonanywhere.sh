#!/bin/bash
# PythonAnywhere Setup Script
#
# Run this script in your PythonAnywhere Bash console after cloning the repo.
# Usage: bash setup_pythonanywhere.sh

set -e

REPO_DIR="$HOME/os-sample-python"
VENV_NAME="os-sample-python-env"
VENV_DIR="$HOME/.virtualenvs/$VENV_NAME"

echo "==> Creating virtualenv: $VENV_NAME"
python3 -m venv "$VENV_DIR"

echo "==> Activating virtualenv"
source "$VENV_DIR/bin/activate"

echo "==> Installing dependencies"
pip install --upgrade pip
pip install -r "$REPO_DIR/requirements.txt"

echo ""
echo "Setup complete."
echo ""
echo "Next steps:"
echo "  1. Go to the PythonAnywhere Web tab and create a new web app (Manual configuration, Python 3.10)."
echo "  2. Set the virtualenv path to: $VENV_DIR"
echo "  3. Open the WSGI configuration file and replace its contents with the contents of pythonanywhere_wsgi.py,"
echo "     replacing YOUR_USERNAME with: $(whoami)"
echo "  4. Reload the web app."
