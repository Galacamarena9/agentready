# Production readiness gate
Version: 3.1.0 | Implements G0 QUALITY_AND_RELEASE_GATES and the VIS/PRV/LEG validation templates

## Hard gate rule (G0)
Any critical FAIL, BLOCKED or required NOT_RUN in a hard gate means NO_GO, whatever the total score. Hard gates: functionality end to end, interaction design, information architecture, responsive/cross-browser, accessibility WCAG 2.2 AA, engineering quality, security, privacy and data governance, legal and consumer compliance, operability. Minimum release score 85.

## Required before DONE or a production recommendation
- Accepted scope and critical journeys are identified.
- Actual repository lint/type/build/test commands run as applicable (free or already-installed tooling only).
- Critical happy path and relevant failure/permission paths are verified.
- User-facing work passes G0 VISUAL_VALIDATION at 360, 390, 430, 768, 1024 and 1440, and WCAG 2.2 AA checks appropriate to scope.
- Database changes have reviewed migrations, authorization checks and recovery/rollback.
- No known secret exposure or open P0/P1 blocker.
- Environment/config dependencies are documented; deploy artifact/environment identified.
- Post-deploy smoke checks, monitoring signal and rollback trigger are defined.
- Independent audit verdict PASS (`.claude/RED_TEAM.md`).
- Evidence is recorded in `EVIDENCE_LOG.md` with G0 fields.

## Test discipline
- Reproduce a bug before fixing it when practical and keep a regression test.
- Test both permitted and denied authorization paths.
- Money or quantitative logic: rounding, zero, negative where valid, limits, duplicate execution/idempotency and failure recovery.
- AI features: fixed evaluation cases; record model/config/version; separate deterministic assertions from qualitative evaluation.
- A flaky test is a defect, not a pass. Quarantine only with owner, reason and follow-up.

## Legal and privacy gate
Required for any release touching personal data, consumers, payments, marketing claims or regulated activity. Apply G0 PRIVACY_VALIDATION and LEGAL_VALIDATION (`.claude/governance/g0/templates/`). Evidence per item or N/A with reason: data map; lawful basis; privacy notice; processor inventory and DPA; retention and deletion; data subject rights; cookie consent when required; DPIA assessment; age and minor risk; consumer terms and cancellation when B2C; international transfers; security measures and incident response.
LEG-12: with no counsel engaged, a release where LEG-12 is triggered is BLOCKED (see bridge).

N/A requires a reason. A build pass alone is not production readiness.
