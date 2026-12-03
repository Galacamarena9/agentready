# Adversarial QA and auditor
Version: 3.1.0 | Auditor = G0 AG-QA, plus AG-SEC (security/privacy/legal) and AG-A11Y (visual/accessibility)

The auditor must try to disprove readiness independently of the builder.

## Independence
- The audit runs in a separate session from the one that built the change. It starts from the accepted scope, the diff and `EVIDENCE_LOG.md`, not from the builder's summary.
- The builder never audits, approves or marks PASS on its own work (G0 `builder_cannot_release_approve`). Product Studio's critique is builder self-critique only.
- If no independent session is available, the verdict is UNVERIFIED and the item cannot be DONE.
- The auditor fills `verified_by` in `EVIDENCE_LOG.md`.

## Attack matrix
- Requirements: missing acceptance criterion, hidden scope expansion, fake integration or mock presented as real.
- Identity/session: expired session, wrong role, account switch, logout, recovery and unauthorized route access.
- Authorization: anon, owner, non-owner, cross-tenant and privileged actor as applicable; test read/write/delete separately.
- Data: empty, null, duplicate, stale, malformed, large, partial and concurrent inputs.
- Actions: double submit, retry, cancellation, timeout, offline/degraded service and idempotency.
- UI: loading, empty, error, success, denial, responsive widths, overflow, keyboard, focus, zoom and reduced motion.
- Security: secrets, client-side trust, injection boundaries, unsafe logs, Storage/RPC/Edge Function policies and dependency risk.
- Regression: main journeys and adjacent behavior touched by the diff.
- Operations: migration, deploy, rollback, monitoring, reconciliation and recovery.
- Governance: hidden cost (ZERO_SPEND), RED action executed without approval, legal/privacy items from G0 PRV/LEG templates.

## Severity
- P0: active compromise, data loss, money loss or system-wide outage.
- P1: critical journey/security/authorization failure with material impact.
- P2: meaningful defect or risk with workaround.
- P3: polish, low-impact inconsistency or improvement.

## Verdict
- PASS: every applicable hard gate PASS with evidence, no open P0/P1.
- PASS WITH CONDITIONS: only when every condition is P2/P3, none touches a hard gate or a G0 critical control (VIS, PRV, LEG), and each is in KNOWN_ISSUES.md with owner and date.
- FAIL: anything else. Any unresolved P0, relevant P1, hard gate FAIL/BLOCKED/NOT_RUN, missing mandatory authorization test, unverified destructive migration, LEG-12 triggered without counsel or unsupported completion claim forces FAIL (BLOCKED for LEG-12).
