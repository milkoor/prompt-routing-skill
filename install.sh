#!/usr/bin/env bash
set -euo pipefail

src_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_one() {
  local dest="$1"
  mkdir -p "$dest/agents"
  cp "$src_dir/SKILL.md" "$dest/SKILL.md"
  cp "$src_dir/agents/openai.yaml" "$dest/agents/openai.yaml"
}

install_one "$HOME/.codex/skills/prompt-routing"
install_one "$HOME/.claude/skills/prompt-routing"
install_one "$HOME/.config/opencode/skills/prompt-routing"

echo "Installed prompt-routing skill into Codex, Claude Code, and OpenCode."
