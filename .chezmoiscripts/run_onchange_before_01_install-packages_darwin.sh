#!/bin/bash
set -euo pipefail

brewfile=$(mktemp)
trap 'rm -f "$brewfile"' EXIT

cat > "$brewfile" <<'EOF'
tap "azure/kubelogin", trusted: true
tap "hashicorp/tap", trusted: true
tap "terraform-linters/tap", trusted: true

brew "ansible"
brew "azure-cli"
brew "azure/kubelogin/kubelogin"
brew "chezmoi"
brew "colima"
brew "docker"
brew "docker-buildx"
brew "docker-compose"
brew "fd"
brew "ffmpeg"
brew "fzf"
brew "gh"
brew "git"
brew "glab"
brew "hashicorp/tap/terraform"
brew "hashicorp/tap/vault"
brew "helm"
brew "helmfile"
brew "kubectl"
brew "kubectx"
brew "ollama"
brew "ripgrep"
brew "ruff"
brew "rustup"
brew "starship"
brew "terraform-docs"
brew "ty"
brew "uv"
brew "wrangler"
brew "xcodegen"
brew "zsh-autosuggestions"

# cask "ankama" # disabled by Homebrew (Gatekeeper), re-enable when available
cask "claude-code"
cask "firefox"
cask "fl-studio"
cask "gcloud-cli"
cask "spotify"
cask "tailscale-app"
cask "terraform-linters/tap/tflint"
# cask "ultimate-vocal-remover" # disabled by Homebrew (Gatekeeper), re-enable when available
cask "visual-studio-code"
cask "vlc"
cask "whatsapp"

vscode "anthropic.claude-code"
vscode "astral-sh.ty"
vscode "charliermarsh.ruff"
vscode "hashicorp.terraform"
vscode "ms-python.python"
vscode "ms-python.vscode-python-envs"
vscode "redhat.ansible"
vscode "redhat.vscode-yaml"
vscode "rust-lang.rust-analyzer"
vscode "svelte.svelte-vscode"
EOF

echo "Installing packages via Homebrew..."
/opt/homebrew/bin/brew bundle --file="$brewfile"

echo "Removing packages not listed above (asks for confirmation)..."
/opt/homebrew/bin/brew bundle cleanup --file="$brewfile" || true

echo "Package installation completed"
