# MICA2 Project Guide

Project-specific config for all Helix workflows in this workspace.
AI reads this file before asking any MICA2-related questions.

**Status: template — every value below is a placeholder.** Fill in the real values as you learn them (ask the user once, then record here so it's never asked again).

## Jira

| Field | Value |
|-------|-------|
| Domain | `{JIRA_DOMAIN}` |
| Project key | `{PROJECT_KEY}` |
| Project ID | `{PROJECT_ID}` |
| Board ID | `{BOARD_ID}` |
| Board URL | `https://{JIRA_DOMAIN}/jira/software/projects/{PROJECT_KEY}/boards/{BOARD_ID}/backlog` |
| QA test-ready filter | *(ask user for the saved filter URL — candidate tickets for AI testing)* |

### Workflow statuses

| Status | Notes |
|--------|-------|
| To Do | Backlog |
| In Progress | Dev working |
| REVIEWING | PR / code review |
| DEPLOYING | Being deployed |
| READY TO TEST | QA pickup point |
| TESTING | QA in progress |
| BLOCKED | Blocked (dev or QA) |
| Done | Closed |

*(Confirm these status names match the actual MICA2 board — Jira workflow names vary per project.)*

### QA lifecycle

1. Dev deploys → transitions to **READY TO TEST**
2. QA picks up → transitions to **TESTING**
3. Pass → transition to **Done** (or follow team convention)
4. Fail → create bug, transition ticket to **BLOCKED**

### Directed transitions (for retest-bug workflow)

| Transition | From → To |
|-----------|-----------|
| pick up by QA | READY TO TEST → TESTING |
| approve by QA | TESTING → Done |
| block | any → BLOCKED |
| Deploy done | DEPLOYING → READY TO TEST |

*(Verify the actual transition IDs via `getTransitionsForJiraIssue` — they differ per project.)*

### Assignee during QA

*(Ask user: does this project change assignee during QA pickup/retest, or track ownership by status only? Record the answer here.)*

## Confluence

| Field | Value |
|-------|-------|
| Space | `{CONFLUENCE_SPACE}` |
| Base URL | `https://{JIRA_DOMAIN}/wiki/spaces/{CONFLUENCE_SPACE}` |

## Figma

| Field | Value |
|-------|-------|
| Working file | `{FIGMA_FILE_URL}` |
| Main frame | `{FIGMA_NODE_ID}` |

## Qase (test management)

| Field | Value |
|-------|-------|
| Project | `{QASE_PROJECT}` |
| Project URL | `https://app.qase.io/project/{QASE_PROJECT}` |
| FE TC Jira-format file | `Draft_Jira_{ISSUE_KEY}.csv` — 10-column Jira table schema; attached to story comment |
| FE TC Qase import file | `Import_Qase_{ISSUE_KEY}.csv` — Qase schema; attached to story comment alongside Draft_Jira (schema: `skills/deprecated/tc-fe-prep-workflow/references/qase-import-format.md`) |
| Type values | `System Test` · `Unit Test` · `Integration Test` *(verify these exist as MICA2 custom Type values before import)* |
| Status value | `Done` *(verify exists as MICA2 custom Status value before import)* |
| Suite | reuse existing MICA2 suite; new suite only with user approval, never a duplicate |

## QA tracking sheet (ticket list + TC status)

*(not configured — ask user for the sheet URL, tab/gid, and column layout, then record here)*

## Screenshot evidence (Drive)

*(not configured — ask user for the root Drive folder and per-ticket naming convention)*

## Bug ticket field schema

*(Ask user whether bug content lives in custom fields (like Expected/Actual result, Test Step, QA Owner) or in the standard `description` field. If custom fields, record the field IDs and meanings here — retest/verdict logic must read the right source.)*

## Notification format (Discord/Slack retest FYI)

*(If this project posts a retest-result notification to a chat channel: record the webhook location, channel/thread, recipient-lookup field (e.g. a "QA Owner" custom field — never the Reporter unless confirmed otherwise), and the exact message template here. See `skills/deprecated/retest-bug-workflow/WORKFLOW.md` for the generic notify steps this config plugs into.)*

## Test Environment

| Env | URL |
|-----|-----|
| Dev | *(not configured — ask user and update this table)* |
| Staging | *(not configured — ask user and update this table)* |
| Production | *(not configured — ask user and update this table)* |

### Auth / login flow

*(not configured — ask user how test accounts authenticate: direct login form, SSO via another portal, etc. Record the flow + role mapping here. Never commit real test credentials — keep those in local agent memory or ask the user each session.)*

## Default assignee / reporter

*(not configured — ask user and update this table)*

## Preferred CSV format

Default: UTF-8, comma-separated, with header row (per `references/csv-export-rules.md`).
