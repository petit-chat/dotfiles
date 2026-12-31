#!/bin/bash
set -euo pipefail

# iCloud doesn't keep file permissions, and ssh refuses readable private keys
private="$HOME/Documents/Private"
[ -d "$private" ] || exit 0
chmod 700 "$private" "$private/ssh" 2>/dev/null || true
chmod 600 "$private"/ssh/id_* "$private/ssh/config" "$private/zshrc.local" "$private/claude/mcp-servers.json" "$private/pressreel/config.toml" 2>/dev/null || true
