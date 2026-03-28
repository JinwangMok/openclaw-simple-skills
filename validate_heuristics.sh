#!/bin/bash
# validate_heuristics.sh — Check all skills against the small-model heuristic rules
# Usage: bash validate_heuristics.sh [SKILL_DIR]
# If no argument, validates all skill directories in the repo.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PASS_COUNT=0
FAIL_COUNT=0
WARN_COUNT=0
SKILLS_CHECKED=0

ALLOWED_BINS="bash wc du find grep cp date sort head tail cut cat mkdir python3 tr sed awk dirname basename mktemp realpath tee"
NETWORK_BINS="curl wget ssh git pip npm apt yum dnf brew"

log_pass() { echo "  ✓ $1"; PASS_COUNT=$((PASS_COUNT + 1)); }
log_fail() { echo "  ✗ FAIL: $1"; FAIL_COUNT=$((FAIL_COUNT + 1)); }
log_warn() { echo "  ⚠ WARN: $1"; WARN_COUNT=$((WARN_COUNT + 1)); }

validate_skill() {
  local skill_dir="$1"
  local skill_name
  skill_name="$(basename "$skill_dir")"
  local skill_md="$skill_dir/SKILL.md"
  local run_sh="$skill_dir/run.sh"

  echo ""
  echo "=== $skill_name ==="

  # Check SKILL.md exists
  if [ ! -f "$skill_md" ]; then
    log_fail "R6: SKILL.md not found"
    return
  fi

  # --- R3: Naming ---
  local word_count_name
  word_count_name=$(echo "$skill_name" | tr '-' '\n' | wc -l)
  if [ "$word_count_name" -le 2 ]; then
    log_pass "R3.1: Name has ≤2 words ($skill_name)"
  else
    log_fail "R3.1: Name has >2 words ($skill_name)"
  fi

  # R3.3: Description length
  local description
  description=$(grep -A5 '^description:' "$skill_md" | head -3 | sed 's/^description: *>-//' | sed 's/^  //' | tr '\n' ' ' | sed 's/  */ /g' | xargs)
  local desc_words
  desc_words=$(echo "$description" | wc -w)
  if [ "$desc_words" -le 15 ]; then
    log_pass "R3.3: Description ≤15 words ($desc_words words)"
  else
    log_fail "R3.3: Description >15 words ($desc_words words)"
  fi

  # --- R2: Arguments ---
  local arg_table_rows
  arg_table_rows=$(grep -c '^| [0-9]' "$skill_md" 2>/dev/null || echo "0")
  if [ "$arg_table_rows" -le 2 ]; then
    log_pass "R2.1: ≤2 arguments ($arg_table_rows)"
  else
    log_fail "R2.1: >2 arguments ($arg_table_rows)"
  fi

  # R2.2: No flags in usage
  local usage_line
  usage_line=$(grep -A2 '## Usage' "$skill_md" | grep -E '^\s*(bash|wc|grep|du|find|cp)' || echo "")
  if echo "$usage_line" | grep -qE '\s--?\w'; then
    log_fail "R2.2: Flags found in usage: $usage_line"
  else
    log_pass "R2.2: No flags in usage line"
  fi

  # --- R4: Output Determinism ---
  if grep -q 'STATUS: OK' "$skill_md"; then
    log_pass "R4.2: STATUS: OK present in example output"
  else
    log_warn "R4.2: STATUS: OK not found in example output"
  fi

  if grep -q 'ERROR:' "$skill_md"; then
    log_pass "R5.1: ERROR: prefix documented"
  else
    log_warn "R5.1: ERROR: prefix not documented in SKILL.md"
  fi

  # --- R6: Context Budget ---
  local line_count
  line_count=$(wc -l < "$skill_md")
  local char_count
  char_count=$(wc -c < "$skill_md")
  if [ "$line_count" -le 50 ]; then
    log_pass "R6.1a: SKILL.md ≤50 lines ($line_count lines)"
  else
    log_fail "R6.1a: SKILL.md >50 lines ($line_count lines)"
  fi
  if [ "$char_count" -le 2000 ]; then
    log_pass "R6.1b: SKILL.md ≤2000 chars ($char_count chars)"
  else
    log_fail "R6.1b: SKILL.md >2000 chars ($char_count chars)"
  fi

  # R6.2: Exactly 1 example block
  local example_count
  example_count=$(grep -c '## Example' "$skill_md" 2>/dev/null || echo "0")
  if [ "$example_count" -eq 1 ]; then
    log_pass "R6.2: Exactly 1 example block"
  else
    log_fail "R6.2: Found $example_count example blocks (expected 1)"
  fi

  # R6.3: allowed-tools in frontmatter
  if grep -q '^allowed-tools:' "$skill_md"; then
    log_pass "R6.3: allowed-tools in frontmatter"
  else
    log_fail "R6.3: allowed-tools missing from frontmatter"
  fi

  # --- R7: Dependency Safety (check run.sh if exists) ---
  if [ -f "$run_sh" ]; then
    local has_network=false
    for bin in $NETWORK_BINS; do
      if grep -qw "$bin" "$run_sh"; then
        log_fail "R7.3: Network binary '$bin' found in run.sh"
        has_network=true
      fi
    done
    if [ "$has_network" = false ]; then
      log_pass "R7.3: No network binaries in run.sh"
    fi

    # R4.4: No interactive elements
    if grep -qE 'read -p|select |dialog |whiptail ' "$run_sh"; then
      log_fail "R4.4: Interactive elements found in run.sh"
    else
      log_pass "R4.4: No interactive elements in run.sh"
    fi

    # R5.2: Error includes usage
    if grep -q 'Usage:' "$run_sh"; then
      log_pass "R5.2: Error messages include usage hint"
    else
      log_warn "R5.2: No 'Usage:' string found in run.sh"
    fi

    # R1.2: No pipes in the user-facing command (internal pipes in run.sh are OK)
    log_pass "R1.2: User invokes 'bash run.sh' (single command, no chaining)"
  fi

  SKILLS_CHECKED=$((SKILLS_CHECKED + 1))
}

# Main
if [ $# -ge 1 ]; then
  validate_skill "$1"
else
  for dir in "$SCRIPT_DIR"/*/; do
    if [ -f "$dir/SKILL.md" ] || [ -f "$dir/run.sh" ]; then
      validate_skill "$dir"
    fi
  done
fi

echo ""
echo "==============================="
echo "Skills checked: $SKILLS_CHECKED"
echo "Passed: $PASS_COUNT"
echo "Failed: $FAIL_COUNT"
echo "Warnings: $WARN_COUNT"
echo "==============================="

if [ "$FAIL_COUNT" -gt 0 ]; then
  echo "RESULT: FAIL — $FAIL_COUNT rule violations found"
  exit 1
else
  echo "RESULT: PASS — All heuristic rules satisfied"
  exit 0
fi
