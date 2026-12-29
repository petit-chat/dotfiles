#!/bin/bash
set -euo pipefail

# Install Homebrew if not present
if [ ! -x /opt/homebrew/bin/brew ]; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "Homebrew already installed"
fi

echo "Creating work directory..."
mkdir -p ~/Work

echo "System setup completed"
