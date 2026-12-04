# Claude Code automatic activation rules

## Purpose
These rules are optimized for Claude Code repository work. Activation is based on task intent and touched files, not on the user explicitly naming Gala Product Studio.

## ALWAYS ACTIVATE
Load this skill before material work when any condition is true:

### Product and interface intent
The request creates, changes, audits, reviews, fixes, improves, tests, ships or plans an app, platform, SaaS, marketplace, portal, dashboard or user-facing digital product.

### UX/UI intent
The request concerns UX, UI, product strategy, information architecture, onboarding, navigation, flows, screens, forms, tables, dashboards, charts, responsive behavior, accessibility, visual polish, conversion, design systems, components, micro-interactions, empty/error/loading states, or frontend experience.

### Repository surface trigger
The task materially changes user-facing files such as React/Next pages or routes, `src/app`, `src/pages`, `src/components`, UI styles, Tailwind/theme/token configuration, component libraries, public assets, frontend tests, or equivalent paths discovered in the repository.

### Gala product trigger
Activate for product work on any Gala portfolio project: PRJ-AR AgentReady, PRJ-WF GC AI Workforce, PRJ-TGA-EU The Gala Alliance Europe, PRJ-TGA-US The Gala Alliance USA/NCAA, PRJ-CAP GALA Capital OS, PRJ-GCC GC Content, PRJ-SG ScopeGuard, PRJ-OPO App Oposiciones, PRJ-DE App Alemán, PRJ-VF GALA Venture Factory OS, or a new Gala digital product. Apply the application-family rules from `gala-stack.md`.

### Release trigger
Activate before declaring a user-facing feature demo-ready, launch-ready or DONE. Run the builder self-critique and quality gates, then request the independent review and the G0 VIS/PRV/LEG checks. If LEG-12 is triggered without counsel sign-off, release is BLOCKED.

## ACTIVATE IN SPECIALIST MODE
If the work is primarily backend but affects a visible user journey, activate only the relevant portions of this skill. Examples: Supabase auth/RLS affecting login or permissions, an API changing UI states, a migration changing forms/tables, or AI output shown to users. Do not redesign unrelated surfaces.

## DO NOT ACTIVATE
Do not load this skill for purely backend refactors with no user-facing effect, dependency maintenance, CI-only work, infrastructure-only work, accounting/documents, generic coding questions, or unrelated repository administration. The root engineering/security instructions still apply.

## Activation procedure in Claude Code
1. Read root `CLAUDE.md` and project memory first.
2. If a trigger matches, read this file, `../SKILL.md`, `venture-factory-bridge.md`, `gala-stack.md`, and only the additional references relevant to the task.
3. Inspect the repository before selecting framework-specific commands or patterns.
4. Print exactly once near the beginning of material work:
   `GALA PRODUCT STUDIO: ACTIVE | mode: <blueprint|audit|design|implementation|release> | stack: <detected or pending>`
5. Do not repeatedly announce activation in every message within the same continuous task.
6. If multiple modes apply, choose the mode matching the immediate deliverable. Move to another mode only when the task actually changes phase.
7. Before DONE, run the relevant quality gates and self-critique, obtain the independent review for release-bound work, and report executed evidence with evidence IDs.

## Mode routing
- `blueprint`: new product, feature definition, flows, IA, scope, requirements.
- `audit`: review, critique, diagnose, compare implementation against requirements.
- `design`: visual direction, screen/component specification, design system, interaction.
- `implementation`: edit/build frontend or user-facing full-stack behavior.
- `release`: final validation, accessibility/responsive checks, regression evidence, G0 VIS/PRV/LEG checks, independent review and launch readiness. First production release is RED (Gala approves).

## Conflict and precedence
Precedence: Gala's explicit instruction > Venture Factory G0 > Gala Claude Operating System > this skill (see `venture-factory-bridge.md`). Project-specific requirements and safety/security constraints also take precedence over this skill. The more restrictive rule wins and conflicts are recorded in `DECISIONS.md`. Never overwrite an established design system, architecture, library, workflow or brand decision merely because this skill contains a preferred pattern. Document a proposed migration separately.

## Context discipline
Do not load every reference for every task. Keep context lean:
- Always: `SKILL.md`, `activation-rules.md`, `venture-factory-bridge.md`, `gala-stack.md`.
- New design: add `output-contracts.md` and `quality-standard.md`.
- Audit/release: add `critique-gate.md` and `quality-standard.md`.
- Small implementation: load only references needed for the changed surface.
