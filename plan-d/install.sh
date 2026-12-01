#!/usr/bin/env bash
# Install the plan-d planning rules into a project for one or more AI coding tools.
#
# Usage: plan-d/install.sh <project-dir> [tool ...]
#
# Tools (default: all):
#   claude    <project>/.claude/skills/plan-d/                  (Claude Code skill)
#   cursor    <project>/.cursor/rules/plan-d.mdc                (Cursor rule, agent-requested)
#   windsurf  <project>/.windsurf/rules/plan-d.md               (Windsurf rule, model decision)
#   copilot   <project>/.github/instructions/plan-d.instructions.md (GitHub Copilot)
#   agents    <project>/AGENTS.md                               (Codex, Cursor, Zed, Amp, Jules and others)
#   all       every tool above
#
# SKILL.md is the single source of truth. The other files are generated from it, so re-run this
# script after changing SKILL.md or template.md. Re-running is safe: files are replaced, and the
# AGENTS.md section is replaced between its markers rather than added twice.

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() { sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

[[ $# -ge 1 ]] || usage 1
[[ "$1" == "-h" || "$1" == "--help" ]] && usage 0

DEST="$1"; shift
[[ -d "$DEST" ]] || { echo "Not a directory: $DEST" >&2; exit 1; }
DEST="$(cd "$DEST" && pwd)"

TOOLS=("$@")
[[ ${#TOOLS[@]} -eq 0 ]] && TOOLS=(all)

# The description from SKILL.md frontmatter.
DESCRIPTION="$(sed -n 's/^description: //p' "$SRC/SKILL.md" | head -1)"

# SKILL.md without its frontmatter, with the template inlined (relative links do not work in rule files).
body() {
  awk 'BEGIN{n=0} /^---$/ && n<2 {n++; next} n>=2' "$SRC/SKILL.md" \
    | sed 's|^Start from \[template.md\](template.md). See \[example.md\](example.md) for a filled-in example.$|Start from the template at the end of this file.|'
  printf '\n## Template\n\n````markdown\n'
  cat "$SRC/template.md"
  printf '````\n'
}

# For AGENTS.md: drop the "# plan-d" title and push other headings down one level, except inside code fences.
demote() {
  awk '/^(```|````)/ {fence=!fence} !fence && /^# plan-d$/ {next} !fence && /^#/ {$0="#" $0} {print}'
}

install_claude() {
  local out="$DEST/.claude/skills/plan-d"
  mkdir -p "$out"
  cp "$SRC/SKILL.md" "$SRC/template.md" "$SRC/example.md" "$out/"
  echo "claude    -> ${out#$DEST/}/"
}

install_cursor() {
  local out="$DEST/.cursor/rules/plan-d.mdc"
  mkdir -p "$(dirname "$out")"
  { printf -- '---\ndescription: %s\nglobs:\nalwaysApply: false\n---\n' "$DESCRIPTION"; body; } > "$out"
  echo "cursor    -> ${out#$DEST/}"
}

install_windsurf() {
  local out="$DEST/.windsurf/rules/plan-d.md"
  mkdir -p "$(dirname "$out")"
  { printf -- '---\ntrigger: model_decision\ndescription: %s\n---\n' "$DESCRIPTION"; body; } > "$out"
  echo "windsurf  -> ${out#$DEST/}"
}

install_copilot() {
  local out="$DEST/.github/instructions/plan-d.instructions.md"
  mkdir -p "$(dirname "$out")"
  { printf -- '---\napplyTo: "**"\ndescription: %s\n---\n' "$DESCRIPTION"; body; } > "$out"
  echo "copilot   -> ${out#$DEST/}"
}

install_agents() {
  local out="$DEST/AGENTS.md" start='<!-- plan-d:start -->' end='<!-- plan-d:end -->'
  local section tmp
  section="$(printf '%s\n' "$start"; printf '\n## Planning (plan-d)\n\n%s\n' "$DESCRIPTION"; body | demote; printf '%s\n' "$end")"
  tmp="$(mktemp)"
  if [[ -f "$out" ]] && grep -qF "$start" "$out"; then
    # Replace the existing section in place.
    printf '%s\n' "$section" > "$tmp.section"
    awk -v s="$start" -v e="$end" -v f="$tmp.section" '
      $0==s {while ((getline line < f) > 0) print line; skip=1; next}
      $0==e {skip=0; next}
      !skip' "$out" > "$tmp"
    mv "$tmp" "$out"; rm -f "$tmp.section"
  else
    { [[ -s "$out" ]] && printf '\n'; printf '%s\n' "$section"; } >> "$out"
    rm -f "$tmp"
  fi
  echo "agents    -> AGENTS.md"
}

for tool in "${TOOLS[@]}"; do
  case "$tool" in
    claude|cursor|windsurf|copilot|agents) "install_$tool" ;;
    all) install_claude; install_cursor; install_windsurf; install_copilot; install_agents ;;
    *) echo "Unknown tool: $tool" >&2; usage 1 ;;
  esac
done
