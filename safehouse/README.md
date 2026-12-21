# safehouse

Sandboxed coding agents via [safehouse](https://github.com/eugene1g/agent-safehouse).

| File                 | Installed to                                   |
| -------------------- | ---------------------------------------------- |
| `safehouse.zsh`      | `~/.config/agent-safehouse/safehouse.zsh`      |
| `local-overrides.sb` | `~/.config/agent-safehouse/local-overrides.sb` |
| `bin/opencode`       | `~/bin/opencode`                               |

Run `./install.sh` to symlink them.

## Setup notes

- `~/bin` must be in `PATH` **before** the opencode installation directory (e.g. `~/.opencode/bin`), so the
  `~/bin/opencode` wrapper shadows the real binary. The wrapper removes `~/bin` from its own `PATH` to avoid recursion.
- `~/.config/agent-safehouse/safehouse.zsh` must be sourced in `~/.zshrc` (provides `safe`, `safeenv`,
  `safe-opencode`):

  ```zsh
  source ~/.config/agent-safehouse/safehouse.zsh
  ```
