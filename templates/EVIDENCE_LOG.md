# EVIDENCE_LOG
One row per check. Fields match G0 `evidence/EVIDENCE_SCHEMA.yaml`. Never delete or rewrite a row; correct with a new row that references the old evidence_id.

| evidence_id | project_id | task_or_control_id | claim | category | status | level | source (command/action + artifact) | environment | captured_at (UTC) | verified_by | caveat |
|---|---|---|---|---|---|---|---|---|---|---|---|

- evidence_id: EV-<PROJECT>-<NNN>. task_or_control_id: task ID or G0 control (VIS-xx, PRV-xx, LEG-xx).
- status: PASS, FAIL, NOT_RUN, BLOCKED, NOT_APPLICABLE, UNVERIFIED.
- level: E0_NONE … E5_BUSINESS_VERIFIED.
- verified_by: the independent auditor session, never the builder. Until audited, status is UNVERIFIED.
