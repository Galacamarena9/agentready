# Venture Factory bridge (Product Studio)
Version: 1.1.0 | Date: 2026-12-02 | Pairs with: Venture Factory Gates G0 v2.3 and GALA CLAUDE OS v3.1

This file binds Gala Product Studio to the governance that already exists. Read it on every activation.

Inside GALA CLAUDE BRAIN, `.claude/VENTURE_FACTORY_BRIDGE.md` is the single source of truth for precedence, ZERO_SPEND, approval levels, statuses, severity, LEG-12 and roles. This file only summarizes those rules for design work; if they ever differ, the OS bridge wins.

## Precedence
1. Gala's explicit instruction in the current conversation.
2. Venture Factory G0 governance (APPROVAL_POLICY, QUALITY_AND_RELEASE_GATES, EVIDENCE_SCHEMA, DATA_CLASSIFICATION, ALERT_POLICY, VISUAL/PRIVACY/LEGAL validation templates).
3. Gala Claude Operating System (`.claude/`, including `.claude/VENTURE_FACTORY_BRIDGE.md`).
4. This skill.

Product Studio is product-design guidance, not an authority over governance. If this skill differs from G0 or the OS, the more restrictive rule wins and the conflict is recorded in `DECISIONS.md`. If the OS or G0 is not installed in the repository, apply the rules in this file as the minimum.

## Project identity
Every repository maps to one G0 project ID, recorded in `PROJECT.md` as `project_id`:
PRJ-AR AgentReady, PRJ-WF GC AI Workforce, PRJ-TGA-EU The Gala Alliance Europe, PRJ-TGA-US The Gala Alliance USA, PRJ-CAP GALA Capital OS, PRJ-GCC GC Content, PRJ-SG ScopeGuard, PRJ-OPO App Oposiciones, PRJ-DE App Alemán, PRJ-VF GALA Venture Factory OS.

## Spending: ZERO_SPEND
Spending mode is ZERO_SPEND (set by Gala, 2026-12-02). Any action that creates a cost above 0 EUR is RED and needs Gala's explicit approval before execution. This includes paid plans or credits (Lovable, Netlify, Supabase, Vercel or similar), paid APIs or AI usage, paid fonts, icon sets, stock imagery or UI kits, paid libraries, domains and ads. Free tiers are allowed only when no payment method is attached and no automatic upgrade is possible. If the cost of an action is unknown, treat it as RED until checked.

## Approval levels (G0 APPROVAL_POLICY)
- GREEN, autonomous: research, local code, branches, tests, documentation, staging/preview, design iteration, accessibility tests.
- AMBER: autonomous within limits; under ZERO_SPEND every EUR limit is 0, so any AMBER action with cost becomes RED.
- RED, Gala's explicit approval: first production release, destructive migration, bulk production delete, weakening access control, domain/DNS change, any cost (budget_overrun), contract or legal commitment, publishing as Gala, mass outreach, new sensitive data category, material privacy change, pricing outside band, real-money investment, project deletion, resuming after a Gala pause.
- Unclassified actions: DENY until classified.
The builder cannot approve its own release (`builder_cannot_release_approve`).

## Roles and independence
- Builder: the Claude session doing the work (G0 AG-PD for design, AG-CTO for implementation).
- Builder self-critique: `critique-gate.md`, run by the builder. It never counts as the release verdict.
- Independent reviewer: a separate Claude session that did not build the work. AG-A11Y for visual/UX/accessibility (VIS checklist), AG-QA for evidence and functional QA, AG-SEC for security, privacy and legal.
- Release approver for RED: Gala (HUM-GALA) only.
- Legal sign-off: HUM-COUNSEL. There is currently no counsel engaged.

## Legal and privacy block on release
Before any user-facing release, demo to external users or "launch-ready" claim, apply the G0 VISUAL_VALIDATION, PRIVACY_VALIDATION and LEGAL_VALIDATION checklists that apply to the project and classify data with DATA_CLASSIFICATION.
If LEG-12 (qualified legal sign-off) is triggered and HUM-COUNSEL has not signed off, the release status is BLOCKED. While no counsel is engaged, this applies in particular to:
- PRJ-TGA-EU and PRJ-TGA-US: athlete profiles (possibly minors), messaging, consent, sports-federation and NCAA rules.
- PRJ-CAP: financial content; real-money execution is out of scope and RED (`real_money_investment`).
- Any product collecting new categories of personal data.
Product Studio never declares a product legally compliant.

## Status and evidence levels
| Status | G0 evidence level | G0 status |
|---|---|---|
| PLANNED | E0_NONE | NOT_STARTED / NOT_RUN |
| IMPLEMENTED | E1_INDICATIVE | IN_PROGRESS |
| TESTED | E2_EXECUTED | PASS or FAIL per check |
| VERIFIED | E3_ENVIRONMENT_VERIFIED (staging) or E4_PRODUCTION_OBSERVED | PASS |
| EVIDENCED | level above with a complete evidence record | PASS |
| DONE | all applicable hard gates PASS and independent review PASS | PASS |
| PARTIAL | some required checks NOT_RUN | NOT_RUN on missing items, never PASS |
| BLOCKED | waiting on a decision, approval, counsel or dependency | BLOCKED |
Business claims (users, revenue, conversion) need E5_BUSINESS_VERIFIED.

## Severity
| Product Studio | G0 | OS | Effect |
|---|---|---|---|
| critical | P0 | S0 | Stop affected operation, notify, blocks release |
| high | P1 | S1 | Blocks DONE and release |
| medium | P2 | S2 | Tracked in KNOWN_ISSUES.md with owner |
| low | P3 | S3 | Backlog |
Use P0–P3 in any artifact that leaves the repository.

## Verdicts
- PASS: all applicable checks pass with evidence.
- PASS WITH CONDITIONS: allowed only when every open item is P2 or P3 and recorded in KNOWN_ISSUES.md with owner and retest condition. Never allowed for a G0 critical control (for example VIS-01, VIS-02, PRV and LEG critical items). In G0 records it is written as PASS plus the linked issues.
- FAIL: any open P0/P1, critical control failed, required check NOT_RUN, or fabricated evidence.

## Viewports
Test at 360, 390, 430, 768, 1024 and 1440 CSS pixels (G0 VISUAL_VALIDATION). These are test points, not product breakpoints.

## Evidence record
Write evidence to `EVIDENCE_LOG.md` (OS) with at least:
`evidence_id`, `project_id`, `control_id` (for example VIS-02, PRV-03, or a task ID), `evidence_level` (E0–E5), artifact or route, environment, viewport/device, action or command, result, date, author session, caveat.
Screenshots prove appearance only, not accessibility or functional correctness.
