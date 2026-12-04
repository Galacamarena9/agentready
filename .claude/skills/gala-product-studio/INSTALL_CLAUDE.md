# Installation and activation (v1.1.0)

Note: inside GALA CLAUDE BRAIN this skill is already installed and its block is already in the root `CLAUDE.md`. Use the root `INSTALL.md`; the steps below are only for installing the skill on its own.

This bundle is a Claude Code project skill. Claude Code discovers skills placed in `.claude/skills/<name>/SKILL.md` automatically; the root `CLAUDE.md` block adds explicit routing and the governance rules so activation does not depend on discovery alone.

Prerequisite: install the GALA CLAUDE OS v3.1 first (root `CLAUDE.md`, `.claude/`, `PROJECT.md` from `templates/PROJECT.md` with a G0 `project_id`). Product Studio sits below Gala > G0 > OS.

## A. Install in a Claude Code project
1. Extract `gala_product_studio_v1.1.zip`.
2. Copy the folder `gala-product-studio` into the repository at `.claude/skills/gala-product-studio/`.
3. Append `assets/claude-code/CLAUDE_SNIPPET.md` to the repository root `CLAUDE.md`, after the OS entrypoint block. Never replace the file. The block is delimited by `<!-- GALA-PRODUCT-STUDIO:BEGIN -->` and `<!-- GALA-PRODUCT-STUDIO:END -->`.
4. Commit these files on a branch so the behavior travels with the repository.
5. Start Claude Code from the repository root.
6. Send the activation prompt in `FIRST_RUN_PROMPT.md` once.
7. Claude must inspect the project, complete `PROJECT.md` using the OS template (adding only a "Product Studio" section) and report the detected stack before implementation.

## B. Activate automatically in every relevant task
Keep the activation block in root `CLAUDE.md`. Verify activation at the beginning of a material task by requiring the status line:
`GALA PRODUCT STUDIO: ACTIVE | mode: <blueprint|audit|design|implementation|release> | project: <PRJ-*> | stack: <detected>`
If the line is absent, instruct Claude: `Activa Gala Product Studio y vuelve a empezar inspeccionando el repositorio.`

## C. Use across all Gala repositories
Repeat steps A1–A4 in each repository, or keep a private GitHub template repository containing the OS, `.claude/skills/gala-product-studio` and the root `CLAUDE.md`. Do not use filesystem symlinks if collaborators, CI or cloud workspaces need the files. Creating a template repository on a free GitHub plan has no cost; any paid plan is RED under ZERO_SPEND.

## D. Update
Replace the full `.claude/skills/gala-product-studio/` folder with the newer package. In root `CLAUDE.md`, replace only the text between the BEGIN and END markers. Commit the update and run the first-run audit again only if the skill changes architecture, gates or project memory requirements.

## E. Verification checklist
- The skill folder exists at the exact path.
- Root `CLAUDE.md` contains the OS entrypoint first and the marked Product Studio block after it.
- `PROJECT.md` has a G0 `project_id`.
- Claude prints the ACTIVE status line for a relevant request.
- Claude reads the project before choosing stack commands.
- Claude uses only PLANNED, IMPLEMENTED, TESTED, VERIFIED, EVIDENCED, DONE, PARTIAL and BLOCKED, with P0–P3 severity.
- Claude asks Gala before any cost above 0 EUR or any RED action.
- Release-bound work goes through an independent review session; LEG-12 without counsel keeps release BLOCKED.
- Claude reports actual commands/results with evidence IDs and does not invent verification.

`agents/ui_metadata.yaml` is optional display metadata for other tools; Claude Code does not use it.
