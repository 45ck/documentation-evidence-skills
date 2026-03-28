#!/usr/bin/env bash
set -euo pipefail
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
for skill in "${SKILLS[@]}"; do
  rm -rf "$HOME/.claude/skills/$skill" "$HOME/.agents/skills/$skill"
done
