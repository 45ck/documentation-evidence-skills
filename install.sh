#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
install_skill() {
  local skill="$1"
  mkdir -p "$HOME/.claude/skills/$skill" "$HOME/.agents/skills/$skill"
  cp "$SCRIPT_DIR/.claude/skills/$skill/SKILL.md" "$HOME/.claude/skills/$skill/SKILL.md"
  cp "$SCRIPT_DIR/.agents/skills/$skill/SKILL.md" "$HOME/.agents/skills/$skill/SKILL.md"
}
SKILLS=(
  appendix-assembler
  architecture-record-writer
  bug-report-writer
  decision-log-writer
  design-rationale-writer
  evaluation-report-writer
  reference-integrity-checker
  spec-writer
  test-case-table-builder
  test-plan-writer
  traceability-matrix-writer
)
for skill in "${SKILLS[@]}"; do install_skill "$skill"; done
