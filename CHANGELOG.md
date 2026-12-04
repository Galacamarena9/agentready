# CHANGELOG — GALA CLAUDE BRAIN

## 1.0.0 — 2026-12-02 (approved by Gala: fixes R1–R7 and "unirlo todo en un súper cerebro operacional")
One installable package with one hierarchy: Gala > Venture Factory G0 v2.3 > GALA CLAUDE OS v3.1 > Gala Product Studio v1.1.
Sources (left untouched): `GALA CLAUDE OS v3 completo` (upload), `reviews/gala_venture_factory_gates_g0_v2.3.zip`, `reviews/gala_product_studio_v1.1.zip`. Review: `reviews/OS_v3_revision.md`.

### OS v3 → v3.1
- R1 New `.claude/VENTURE_FACTORY_BRIDGE.md`: single source of truth for precedence, PRJ-IDs, ZERO_SPEND, GREEN/AMBER/RED, P0–P3, statuses ↔ E0–E5, LEG-12, roles. Read first at startup (`CLAUDE.md`) and referenced by `ROUTER.md`.
- R2 `AUTONOMY_POLICY.md`: ZERO_SPEND, full G0 RED list, deny if unclassified, segregation of duties, approval expiry 24 h / 4 h; "ask only when blocked" never applies to RED.
- R3 `PRODUCTION_GATE.md`: G0 hard gate rule, 6 viewports, legal and privacy gate with G0 PRV/LEG templates, LEG-12 = BLOCKED without counsel, test discipline restored (money, AI evals, flaky tests). FINANCIAL mode and `SECURITY_GATES.md`: real-money execution out of scope and RED.
- R4 Evidence: `templates/EVIDENCE_LOG.md` with G0 EVIDENCE_SCHEMA columns; `PROJECT_MEMORY.md` updated; PARTIAL added to the truth model.
- R5 `RED_TEAM.md`: auditor is a separate session (AG-QA / AG-SEC / AG-A11Y), builder never self-approves, verdict rules aligned with G0 hard gates.
- R6 `templates/PROJECT.md` with `project_id`, G0 record, ZERO_SPEND and LEG-12; all templates with columns; `REPORTING.md` in Spanish with a cost line; version headers; `check_install.sh` checks bridge, G0, Product Studio, markers and project_id.

### Integration
- R7 Product Studio v1.1 replaces the unfixed copy in `.claude/skills/gala-product-studio/`; paths repointed to this layout (see its CHANGELOG, 1.1.0-os3.1). Its bridge now defers to the OS bridge.
- G0 v2.3 included unchanged in `.claude/governance/g0/` so rules resolve inside every repository.
- One root `CLAUDE.md` with two marked blocks (`GALA-CLAUDE-OS`, then `GALA-PRODUCT-STUDIO`), one `INSTALL.md`, one `FIRST_RUN_PROMPT.md` in Spanish.
- Removed the empty `docs/` and `.claude/commands/` folders from the v3 upload.
