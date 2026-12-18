#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
MODE="symlink"
DRY_RUN=0
UNINSTALL=0
INSTALL_ALL=0
TARGETS=""

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Install global/AGENTS.md and standards/*.md for installed coding harnesses.
By default, auto-detects harnesses whose config directory already exists.

Supported targets:
  opencode  ~/.config/opencode/AGENTS.md
  forge     ~/.config/forge/AGENTS.md
  pi        ~/.pi/agent/AGENTS.md
  codex     ~/.codex/AGENTS.md
  claude    ~/.claude/CLAUDE.md
  agy       ~/.gemini/GEMINI.md (Antigravity / Gemini CLI)
  dsh       ~/.config/dsh/AGENTS.md
  goose     ~/.config/goose/.goosehints

Options:
  --all            Install for all supported targets (creates missing dirs)
  --targets LIST   Comma-separated subset of targets (e.g. opencode,pi,claude)
  --copy           Copy files instead of symlinking (default: symlink)
  --dry-run        Show planned actions without modifying files
  --uninstall      Remove symlinks created by this repo
  -h, --help       Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)
      INSTALL_ALL=1; shift
      ;;
    --targets)
      [[ $# -ge 2 ]] || {
        echo "--targets requires an argument" >&2; exit 1
      }
      TARGETS="$2"; shift 2
      ;;
    --copy)
      MODE="copy"; shift
      ;;
    --dry-run)
      DRY_RUN=1; shift
      ;;
    --uninstall)
      UNINSTALL=1; shift
      ;;
    -h | --help)
      usage; exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2; exit 1
      ;;
  esac
done

TS="$(date +%Y%m%d-%H%M%S)"
log() { printf '%s\n' "$*"; }

target_path() {
  case "$1" in
    opencode) printf '%s\n' "$CONFIG_DIR/opencode/AGENTS.md" ;;
    forge) printf '%s\n' "$CONFIG_DIR/forge/AGENTS.md" ;;
    pi) printf '%s\n' "$HOME/.pi/agent/AGENTS.md" ;;
    codex) printf '%s\n' "$HOME/.codex/AGENTS.md" ;;
    claude) printf '%s\n' "$HOME/.claude/CLAUDE.md" ;;
    agy) printf '%s\n' "$HOME/.gemini/GEMINI.md" ;;
    dsh) printf '%s\n' "$CONFIG_DIR/dsh/AGENTS.md" ;;
    goose) printf '%s\n' "$CONFIG_DIR/goose/.goosehints" ;;
    *)
      echo "Unknown target: $1" >&2
      exit 1
      ;;
  esac
}

install_item() {
  local src="$1"
  local dst="$2"
  local dst_dir
  dst_dir="$(dirname "$dst")"

  if [[ "$UNINSTALL" -eq 1 ]]; then
    if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
      log "remove symlink: $dst"
      [[ "$DRY_RUN" -eq 1 ]] || rm -f "$dst"
    fi
    return 0
  fi

  if [[ -L "$dst" ]] && [[ "$MODE" == "symlink" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
    log "ok (linked): $dst"
    return 0
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    if [[ -L "$dst" ]]; then
      log "replace symlink: $dst"
      [[ "$DRY_RUN" -eq 1 ]] || rm -f "$dst"
    else
      local bak="${dst}.bak-${TS}"
      log "backup: $dst -> $bak"
      [[ "$DRY_RUN" -eq 1 ]] || mv "$dst" "$bak"
    fi
  fi

  [[ "$DRY_RUN" -eq 1 ]] || mkdir -p "$dst_dir"

  if [[ "$MODE" == "symlink" ]]; then
    log "link: $dst -> $src"
    [[ "$DRY_RUN" -eq 1 ]] || ln -s "$src" "$dst"
  else
    log "copy: $src -> $dst"
    [[ "$DRY_RUN" -eq 1 ]] || cp -p "$src" "$dst"
  fi
}

ALL_TARGETS=(opencode forge pi codex claude agy dsh goose)

if [[ -n "$TARGETS" ]]; then
  IFS=',' read -r -a SELECTED_TARGETS <<<"$TARGETS"
else
  SELECTED_TARGETS=("${ALL_TARGETS[@]}")
fi

# 1. Global instructions for selected/detected harnesses
for name in "${SELECTED_TARGETS[@]}"; do
  dst="$(target_path "$name")"
  dst_dir="$(dirname "$dst")"
  if [[ "$UNINSTALL" -eq 1 || "$INSTALL_ALL" -eq 1 || -n "$TARGETS" || -d "$dst_dir" ]]; then
    install_item "$REPO_DIR/global/AGENTS.md" "$dst"
  else
    log "skip ($name): $dst_dir not present (use --all or --targets $name)"
  fi
done

# 2. On-demand standards under ~/.config/standards/
for f in "$REPO_DIR/standards/"*.md; do
  [[ -e "$f" ]] || continue
  install_item "$f" "$CONFIG_DIR/standards/$(basename "$f")"
done

log "Done."
