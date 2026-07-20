#!/usr/bin/env bash
# Activate mica2-qa git hooks (pre-commit → secret-shape guard on skill/reference/command files).
# Run once per clone:  bash scripts/setup-hooks.sh
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
chmod +x "$ROOT"/scripts/hooks/* 2>/dev/null || true
git -C "$ROOT" config core.hooksPath scripts/hooks
echo "✅ mica2-qa hooks active (core.hooksPath=scripts/hooks)."
