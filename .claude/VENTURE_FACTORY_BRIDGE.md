# VENTURE FACTORY BRIDGE
Version: 3.1.0 | Date: 2026-12-02 | Source of truth for governance inside GALA CLAUDE BRAIN
G0 files: `.claude/governance/g0/` (Venture Factory Gates G0 v2.3, manifest `MANIFEST_G0_V2.yaml` 2.3.0; `MANIFEST.yaml` and `MANIFEST_VALIDATION.yaml` are older and kept only for history)

## Precedence (one hierarchy, no duplicates)
1. Gala's explicit instruction in the current conversation.
2. Venture Factory G0 (`.claude/governance/g0/`): APPROVAL_POLICY, QUALITY_AND_RELEASE_GATES, EVIDENCE_SCHEMA, DATA_CLASSIFICATION, ALERT_POLICY, VISUAL/PRIVACY/LEGAL validation templates.
3. GALA CLAUDE OS (`CLAUDE.md` OS block and `.claude/*.md`).
4. Gala Product Studio (`.claude/skills/gala-product-studio/`).
If two layers differ, the more restrictive rule wins and the conflict is recorded in `DECISIONS.md`. Lower layers may summarize this file but never redefine it; this file is the reference.

## Project identity
Every repository maps to exactly one G0 project ID in `PROJECT.md` (`project_id`): PRJ-AR AgentReady, PRJ-WF GC AI Workforce, PRJ-TGA-EU The Gala Alliance Europe, PRJ-TGA-US The Gala Alliance USA, PRJ-CAP GALA Capital OS, PRJ-GCC GC Content, PRJ-SG ScopeGuard, PRJ-OPO App Oposiciones, PRJ-DE App Alemán, PRJ-VF GALA Venture Factory OS. The project record in `.claude/governance/g0/validation/projects/` and `registries/PORTFOLIO_REGISTRY.yaml` wins over `PROJECT.md` if they disagree.

## Spending: ZERO_SPEND (set by Gala, 2026-12-02)
Any action that creates a cost above 0 EUR is RED: paid plans or credits (Lovable, Netlify, Supabase, Vercel and similar), paid APIs or AI usage, fonts, icons, stock, UI kits, libraries, domains, ads, subscriptions. Free tiers only with no payment method attached and no automatic upgrade. Unknown cost = RED until checked. Never split a paid action to avoid approval. Lifted only by Gala in writing (recorded in DECISIONS.md).

## Approval levels (G0 APPROVAL_POLICY)
| G0 level | Meaning here |
|---|---|
| GREEN | Execute without approval (`.claude/AUTONOMY_POLICY.md`) |
| AMBER | Under ZERO_SPEND all EUR limits are 0, so any AMBER action with cost is RED |
| RED | Only Gala (HUM-GALA) approves, before execution |
| Unclassified | Denied until classified (DENY_IF_UNCLASSIFIED) |

## Severity
P0–P3, same scale as G0 ALERT_POLICY. P0: active compromise, data/money loss, outage → stop affected operations, contain, preserve evidence, notify Gala immediately. P1: critical journey/security/authorization failure → blocks DONE and release. P2: tracked in KNOWN_ISSUES with owner. P3: backlog.

## Status and evidence levels
| Status | G0 evidence level | G0 status |
|---|---|---|
| PLANNED | E0_NONE | NOT_STARTED / NOT_RUN |
| IMPLEMENTED | E1_INDICATIVE | IN_PROGRESS |
| TESTED | E2_EXECUTED | PASS or FAIL per check |
| VERIFIED | E3_ENVIRONMENT_VERIFIED (staging) or E4_PRODUCTION_OBSERVED | PASS |
| EVIDENCED | level above + complete evidence row | PASS |
| DONE | all applicable hard gates PASS + independent audit PASS | PASS |
| PARTIAL | some required checks NOT_RUN | NOT_RUN on the missing items |
| BLOCKED | — | BLOCKED |
Business claims need E5_BUSINESS_VERIFIED. "Legally compliant" needs qualified review plus evidence.

## Legal: LEG-12
No qualified counsel is engaged (HUM-COUNSEL deferred by Gala, 2026-12-02). This does not block G0. A product release whose LEG-12 is triggered stays BLOCKED until counsel signs off. Likely triggers: PRJ-TGA-EU and PRJ-TGA-US (athlete profiles, possible minors, messaging, federation/NCAA rules), PRJ-CAP (financial content). Claude prepares drafts and checklists but never marks legal compliance as PASS on its own review.

## Roles and independence
Builder: the session doing the work (G0 AG-CTO / AG-PD). Auditor: a separate session acting as AG-QA, plus AG-SEC (security/privacy/legal) and AG-A11Y (visual/accessibility). The builder never audits, approves or marks PASS on its own work. RED approver: HUM-GALA. Legal sign-off: HUM-COUNSEL.

## Validation sequence for release
Follow `.claude/governance/g0/validation/PROJECT_VALIDATION_SEQUENCE.yaml`: instantiate VIS/PRV/LEG templates, run them, remediate GREEN items, escalate RED or counsel issues, independent evidence audit, gate decision. Viewports 360, 390, 430, 768, 1024, 1440. Minimum release score 85 and every hard gate PASS.
