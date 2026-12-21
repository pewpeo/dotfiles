# Sourced by bin/opencode (~/.config/agent-safehouse/safehouse.zsh).
SAFEHOUSE_APPEND_PROFILE="$HOME/.config/agent-safehouse/local-overrides.sb"

# keychain: gh cli
# macos-gui: browser/osascript/GUI apps (e.g. t3code)
# nvim share: /editor
safe() {
    safehouse \
      --append-profile="$SAFEHOUSE_APPEND_PROFILE" \
      --enable=keychain \
      --enable=docker \
      --enable=macos-gui \
      --add-dirs=~/.local/share/nvim \
      --add-dirs=~/.local/state/ai-gateway \
      --add-dirs=~/.cache \
      --add-dirs=~/Library/Caches/cargo-zigbuild \
      --add-dirs=~/.claude \
      --add-dirs=~/.config/opencode \
      --add-dirs=~/.config/gh \
      --add-dirs=~/.t3 \
      --add-dirs=~/Code \
      --add-dirs-ro=~/.pi/agent \
      --add-dirs-ro=~/.aclirc \
      --add-dirs-ro=~/.config/agent-safehouse \
      "$@"
}

safeenv() { safe --env "$@"; }

safe-opencode() { safeenv opencode --standalone "$@"; }
