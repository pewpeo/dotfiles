#!/usr/bin/env bash
# Copy safehouse config into place.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/bin ~/.config/agent-safehouse
install -m 644 "$here/safehouse.zsh"      ~/.config/agent-safehouse/safehouse.zsh
install -m 644 "$here/local-overrides.sb" ~/.config/agent-safehouse/local-overrides.sb
install -m 755 "$here/bin/opencode"       ~/bin/opencode
