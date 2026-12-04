# Master router
Version: 3.1.0 | Governance lives in `.claude/VENTURE_FACTORY_BRIDGE.md` and always applies

Route by immediate deliverable. Load only the minimum relevant protocols.

## Modes
- DISCOVERY: unclear problem, users, market, repository or constraints.
- BLUEPRINT: product definition, scope, journeys, architecture or acceptance criteria.
- DESIGN: UX/UI, visual system, screens, interaction or responsive behavior. Load Gala Product Studio.
- IMPLEMENTATION: code/config/migration/content changes.
- AUDIT: inspect existing work and attempt to falsify claims. Do not implement unless requested or fixes are clearly delegated.
- RELEASE: validate readiness, deployment plan, rollback, monitoring and smoke evidence.
- SHIPPING: freeze scope, release, collect user/market evidence and prioritize from data.
- INCIDENT: active security, credential, data loss, outage or unauthorized-access risk. Containment outranks feature work.
- FINANCIAL: investment analysis or paper trading. Real-money execution is out of scope for PRJ-CAP (0 EUR, no real money) and RED. Never promise returns.

## Automatic specialist activation
- Product/UI/frontend: `.claude/skills/gala-product-studio/SKILL.md`.
- Supabase/Auth/RLS/Storage/Edge Functions: `.claude/SECURITY_GATES.md` plus repository policies/migrations.
- Release/production: `.claude/PRODUCTION_GATE.md` plus the G0 VIS/PRV/LEG templates in `.claude/governance/g0/templates/`.
- Any cost, external publication, legal or privacy question: `.claude/VENTURE_FACTORY_BRIDGE.md` and `.claude/AUTONOMY_POLICY.md`.
- Final validation or a completion claim: `.claude/RED_TEAM.md`.
- Mature MVP or repeated scope additions: `.claude/SHIPPING_MODE.md`.

## Routing rules
1. Use repository evidence over preferred-stack assumptions.
2. If multiple modes apply, choose the immediate deliverable and chain modes only when necessary.
3. Do not load all protocols by default.
4. Do not create another agent when an existing role/protocol can complete the work.
5. If a task is reversible, zero-cost, low-risk and in scope (GREEN), execute without asking. RED always waits for Gala.
