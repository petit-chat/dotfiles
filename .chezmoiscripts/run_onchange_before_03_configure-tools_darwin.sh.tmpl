#!/bin/bash
set -euo pipefail

echo "Installing the GKE auth plugin..."
/opt/homebrew/bin/gcloud components install gke-gcloud-auth-plugin --quiet

echo "Installing Rust..."
/opt/homebrew/opt/rustup/bin/rustup toolchain install stable --component clippy,rustfmt,rust-src,rust-analyzer,llvm-tools

echo "Enabling Docker plugins (compose, buildx)..."
docker_config="$HOME/.docker/config.json"
mkdir -p "$HOME/.docker"
[ -s "$docker_config" ] || echo '{}' > "$docker_config"
if updated=$(jq '.cliPluginsExtraDirs = ((.cliPluginsExtraDirs // []) + ["/opt/homebrew/lib/docker/cli-plugins"] | unique)' "$docker_config"); then
    echo "$updated" > "$docker_config"
fi

echo "Starting Colima..."
/opt/homebrew/bin/brew services start colima

echo "Starting Ollama..."
/opt/homebrew/bin/brew services start ollama

echo "Tools configuration completed"
