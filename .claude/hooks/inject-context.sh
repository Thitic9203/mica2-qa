#!/bin/bash
# Inject MICA2 QA workspace context at session start
cd "$CLAUDE_PROJECT_DIR" 2>/dev/null || exit 0

# Auto-update skills from remote (safe no-op if no remote / not a repo)
BEFORE=$(git rev-parse HEAD 2>/dev/null)
git pull --ff-only origin main --quiet 2>/dev/null
AFTER=$(git rev-parse HEAD 2>/dev/null)
if [ "$BEFORE" != "$AFTER" ]; then
  echo "=== Skills updated ($(git log --oneline "$BEFORE".."$AFTER" 2>/dev/null | wc -l | tr -d ' ') new commit(s)) ==="
fi

echo "=== MICA2 QA Workspace ==="
echo "Project config + links: references/mica2-project-guide.md (fill in the {PLACEHOLDER}s)"
echo ""
echo "Helix commands: /helix  /tc-fe-prep  /tc-api-prep  /retest-bug  /testing-ticket  /create-bug"
echo ""

# Show WIP context if exists
if [ -f .claude/session-context.md ]; then
  echo "=== WIP Context ==="
  cat .claude/session-context.md
fi
