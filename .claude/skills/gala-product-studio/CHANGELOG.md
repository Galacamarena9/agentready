# CHANGELOG — Gala Product Studio

## 1.1.0-os3.1 — 2026-12-02
Packaged inside GALA CLAUDE OS v3.1 (fix R7, approved by Gala). Content unchanged; only paths now point to the v3.1 layout: `.claude/VENTURE_FACTORY_BRIDGE.md` instead of `docs/claude-os/VENTURE_FACTORY_BRIDGE.md`, and `templates/PROJECT.md` instead of `docs/claude-os/PROJECT_TEMPLATE.md`. Pairs with OS v3.1 instead of v2.1.

## 1.1.0 — 2026-12-02
Approved by Gala on 2026-12-02 (fixes A1–A11 of `reviews/PS_revision.md`). Base: original unversioned package (treated as 1.0.0), left untouched.

- A1 (H1) Precedence: new `references/venture-factory-bridge.md`. Gala > G0 > OS > Product Studio; the more restrictive rule wins. The snippet no longer calls the skill an "authority". Updated SKILL.md, activation-rules.md and the snippet.
- A2 (H2) ZERO_SPEND: any cost above 0 EUR is RED. Free tiers only without a payment method or auto-upgrade. Decision gates now defer to the G0 APPROVAL_POLICY RED list, and unclassified actions are denied. Updated SKILL.md, gala-stack.md (Supabase, Netlify, Lovable) and the snippet.
- A3 (H3) Independence: critique-gate.md is split into "Builder self-critique" and "Independent release review", the latter run by a separate session (AG-A11Y, AG-QA or AG-SEC). The builder cannot approve a release.
- A4 (H4) Legal and privacy: release mode requires the G0 VIS, PRV and LEG checks plus DATA_CLASSIFICATION. LEG-12 triggered without counsel sign-off means BLOCKED. Added explicit notes for PRJ-TGA-EU, PRJ-TGA-US and PRJ-CAP. Added a legal and privacy gate in quality-standard.md.
- A5 (H5, H6) Single status vocabulary: PLANNED, IMPLEMENTED, TESTED, VERIFIED, EVIDENCED, DONE, PARTIAL and BLOCKED, mapped to E0–E5. "PARTIALLY VERIFIED" is removed. Severity uses P0–P3, with critical/high/medium/low as aliases. PASS WITH CONDITIONS is limited to P2/P3 items in KNOWN_ISSUES and is never allowed on a G0 critical control.
- A6 (H7) Viewports aligned with G0: 360, 390, 430, 768, 1024 and 1440.
- A7 (H8) Evidence record in EVIDENCE_LOG.md with evidence_id, project_id, control_id and evidence_level. Output contracts updated.
- A8 (H9) FIRST_RUN_PROMPT uses the OS PROJECT_TEMPLATE with a G0 project_id and only adds a "Product Studio" section. It never overwrites an existing PROJECT.md.
- A9 (H10) Snippet wrapped in `<!-- GALA-PRODUCT-STUDIO:BEGIN/END -->` markers. INSTALL now covers the OS prerequisite, the CLAUDE.md order (OS first), the zip name and `.claude/skills/` autodiscovery. The status line now includes the project.
- A10 (H11, H12) The 10 PRJ-* IDs are listed. "copilot" is removed from the description. Capital OS runs at 0 EUR with real money out of scope (RED). ui_metadata.yaml is marked optional.
- A11 Added a version header (SKILL.md body), CHANGELOG.md and MANIFEST.md.
