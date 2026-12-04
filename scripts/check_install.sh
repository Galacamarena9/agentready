#!/bin/sh
set -eu
fail=0
for f in CLAUDE.md .claude/VENTURE_FACTORY_BRIDGE.md .claude/ROUTER.md .claude/AUTONOMY_POLICY.md .claude/PRODUCTION_GATE.md .claude/RED_TEAM.md .claude/SHIPPING_MODE.md .claude/SECURITY_GATES.md .claude/REPORTING.md .claude/PROJECT_MEMORY.md \
  .claude/skills/gala-product-studio/SKILL.md .claude/skills/gala-product-studio/references/venture-factory-bridge.md \
  .claude/governance/g0/MANIFEST_G0_V2.yaml .claude/governance/g0/governance/APPROVAL_POLICY.yaml .claude/governance/g0/evidence/EVIDENCE_SCHEMA.yaml \
  templates/PROJECT.md templates/EVIDENCE_LOG.md; do
  test -f "$f" || { echo "MISSING: $f"; fail=1; }
done
for m in "GALA-CLAUDE-OS:BEGIN" "GALA-CLAUDE-OS:END" "GALA-PRODUCT-STUDIO:BEGIN" "GALA-PRODUCT-STUDIO:END"; do
  grep -q "$m" CLAUDE.md || { echo "MISSING marker in CLAUDE.md: $m"; fail=1; }
done
for f in PROJECT.md EVIDENCE_LOG.md NEXT_ACTION.md; do
  test -f "$f" || echo "NOTE: root $f not created yet (copy from templates/)"
done
if [ -f PROJECT.md ] && ! grep -q "project_id: PRJ-" PROJECT.md; then echo "NOTE: PROJECT.md has no G0 project_id yet"; fi
[ "$fail" -eq 0 ] && echo "GALA CLAUDE BRAIN: installation structure OK" || exit 1
