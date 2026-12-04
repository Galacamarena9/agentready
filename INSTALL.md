# Installation — GALA CLAUDE BRAIN v1.0
One package: GALA CLAUDE OS v3.1 + Venture Factory Gates G0 v2.3 + Gala Product Studio v1.1. Zero cost.

1. Extract the bundle at the repository root. You get `CLAUDE.md`, `.claude/` (OS, G0 governance in `.claude/governance/g0/`, Product Studio in `.claude/skills/gala-product-studio/`), `templates/`, `scripts/`, `FIRST_RUN_PROMPT.md`.
2. If the repository already has a root `CLAUDE.md`, merge, do not overwrite: keep project-specific rules and paste the two marked blocks in this order: `GALA-CLAUDE-OS` first, then `GALA-PRODUCT-STUDIO`.
3. If project memory files do not exist at the root, copy them from `templates/` (`PROJECT.md`, `CURRENT_STATE.md`, `NEXT_ACTION.md`, `KNOWN_ISSUES.md`, `DECISIONS.md`, `EVIDENCE_LOG.md`, `BACKLOG.md`). Never overwrite existing ones.
4. Fill `project_id` in `PROJECT.md` with the G0 ID.
5. Run `sh scripts/check_install.sh` from the root.
6. Commit on a dedicated branch.
7. Start Claude Code from the repository root and send `FIRST_RUN_PROMPT.md` once.
8. Verify the startup line (`GALA OS: ACTIVE | project: PRJ-… | … | spend: ZERO_SPEND`) and that detected stack/commands match the repository.
9. No production action until the baseline report passes and Gala has approved the RED action.

## Updating
Replace `.claude/` folders as a whole. In `CLAUDE.md` replace only the text between each BEGIN/END marker. Keep project memory files. G0 updates go into `.claude/governance/g0/` and must keep `MANIFEST_G0_V2.yaml` as the current manifest.
