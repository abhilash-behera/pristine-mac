#!/usr/bin/env bash

set -e

echo
echo "========================================="
echo " Installing Pristine Mac"
echo "========================================="
echo

if [[ "$OSTYPE" != darwin* ]]; then
    echo "❌ Pristine Mac supports macOS only."
    exit 1
fi

echo "✓ macOS detected"

command -v zsh >/dev/null || {
    echo "❌ zsh is required."
    exit 1
}

echo "✓ zsh detected"

chmod +x bin/pristine

sudo ln -sf "$(pwd)/bin/pristine" /usr/local/bin/pristine

echo
echo "========================================="
echo "Installation Complete"
echo "========================================="
echo
echo "Run:"
echo
echo "pristine"
echo
