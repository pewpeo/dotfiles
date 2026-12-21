#!/usr/bin/env bash
# Symlink safehouse config into place.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/bin ~/.config/agent-safehouse
ln -sfn "$here/safehouse.zsh"      ~/.config/agent-safehouse/safehouse.zsh
ln -sfn "$here/local-overrides.sb" ~/.config/agent-safehouse/local-overrides.sb
ln -sfn "$here/bin/opencode"       ~/bin/opencode
