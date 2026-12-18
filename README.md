# agent-standards

Shared global `AGENTS.md` and on-demand language/security standards for AI coding harnesses.

## Layout

- `global/AGENTS.md` — Streamlined global instructions (anti-looping reasoning discipline, core rules, integrity, verification).
- `standards/` — On-demand guides loaded only when editing that language, security boundary, or repo:
  - `BASH.md`, `PYTHON.md`, `GO.md`, `TS_JS.md`, `C_CPP.md`, `RUST.md`, `SECURITY.md`

## Install

```bash
git clone git@github.com:Cass67/agent-standards.git ~/git/agent-standards
cd ~/git/agent-standards
./install.sh
```

By default, `install.sh` auto-detects installed harnesses whose config directory exists and symlinks `global/AGENTS.md` to them, plus symlinks `standards/*.md` into `~/.config/standards/` (backing up any existing non-symlink files first). On another machine, `git pull` updates everything immediately.

### Supported Harnesses

| Target | Path |
|---|---|
| `opencode` | `~/.config/opencode/AGENTS.md` |
| `forge` | `~/.config/forge/AGENTS.md` |
| `pi` | `~/.pi/agent/AGENTS.md` |
| `codex` | `~/.codex/AGENTS.md` |
| `claude` | `~/.claude/CLAUDE.md` |
| `agy` | `~/.gemini/GEMINI.md` |
| `dsh` | `~/.config/dsh/AGENTS.md` |
| `goose` | `~/.config/goose/.goosehints` |

### Options
- `./install.sh --all` — install for all supported harnesses (creating missing directories)
- `./install.sh --targets opencode,pi,claude` — install only the named harnesses
- `./install.sh --dry-run` — preview changes
- `./install.sh --copy` — copy files instead of symlinking
- `./install.sh --uninstall` — remove symlinks created by this repo
