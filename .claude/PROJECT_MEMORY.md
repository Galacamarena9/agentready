# Project memory protocol
Version: 3.1.0

Required living files at repository root:
- `PROJECT.md`: G0 `project_id`, mission, users, scope, stack, environments, critical journeys, sensitive assets, commands, spending mode and LEG-12 status. Product Studio adds only its own section.
- `CURRENT_STATE.md`: what actually exists and its evidence-backed status.
- `DECISIONS.md`: date, decision, alternatives, rationale, consequences and status; also RED approvals (action, approver, expiry, cost EUR) and layer conflicts.
- `KNOWN_ISSUES.md`: ID, severity (P0–P3), evidence_id, impact, workaround, owner and status.
- `EVIDENCE_LOG.md`: one row per check with the G0 EVIDENCE_SCHEMA fields (see `templates/EVIDENCE_LOG.md`).
- `NEXT_ACTION.md`: exactly one recommended action and a short ordered queue.

Update memory after material work. Do not rewrite history to make outcomes look successful. Mark decisions superseded instead of deleting rationale. Do not place secrets or unnecessary personal data in memory files.
