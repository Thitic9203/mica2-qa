#!/bin/bash
# Inject key decisions back into context before auto-compaction
cat <<'DECISIONS'
=== MICA2 QA Session Decisions (auto-injected) ===
- Project: MICA2 (fill in Jira key/project ID/board in references/mica2-project-guide.md)
- Skill content language: English only
- Chat language: Thai OK
- QA lifecycle: READY TO TEST → TESTING → Done / BLOCKED
- Workspace guide: references/mica2-project-guide.md (read before asking MICA2 config)
- .md edits in skills/references/commands/ are safe, do without asking
DECISIONS
