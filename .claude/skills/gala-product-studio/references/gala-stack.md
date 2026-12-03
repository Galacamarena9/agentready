# Gala stack playbook

## Spending rule
ZERO_SPEND applies to every tool in this playbook. Free tiers only, with no payment method attached and no automatic upgrade. Upgrading a plan, buying credits, enabling paid add-ons, buying a domain, or adding a paid font, icon set, stock image, UI kit or library is RED and needs Gala's explicit approval first. If the cost is unknown, treat it as RED.

## Default environment, never a blind assumption
Gala commonly builds with Claude Code, GitHub, Supabase, Lovable and Netlify. Frontends may use React or Next.js, TypeScript and Tailwind CSS. Detect the repository's actual stack from package files, config, imports, lockfiles, deployment settings and existing conventions before choosing commands or architecture. Preserve the detected framework and package manager unless a documented migration is approved.

## Stack detection order
1. Read `package.json`, lockfiles, framework configs, `tsconfig.json`, Tailwind/PostCSS configuration, environment examples, Supabase folders, Netlify configuration, CI workflows and README.
2. Discover actual scripts. Never invent `npm run` commands.
3. Identify deployment target, environments, auth model, data classification, critical routes and external services.
4. Produce a short stack card: framework, runtime, package manager, UI system, state/data approach, backend, database/auth/storage, test tools, deployment, observability and unknowns.
5. If Lovable generated the project, treat its code as normal production code: inspect, refactor carefully, remove duplication only with tests, and do not overwrite working integrations.

## React and Next.js
- Prefer TypeScript with strict checks where the existing project supports it.
- Respect server/client boundaries in Next.js. Keep secrets and privileged Supabase operations server-side.
- Avoid unnecessary client components, global state, re-renders and large dependency additions.
- Use semantic HTML before custom ARIA. Preserve keyboard and focus behavior.
- Use route-level error/loading states when supported by the framework.

## Tailwind and component systems
- Reuse existing tokens and component primitives. If shadcn/ui, Radix or another library is present, extend it rather than creating a competing system.
- Centralize color roles, spacing, radius, typography and motion. Avoid arbitrary values and one-off class combinations when a reusable component/token is warranted.
- Maintain an intentional visual identity; do not ship the default library appearance unchanged.

## Supabase
- Treat Row Level Security as mandatory for exposed tables unless a documented architecture prevents direct client access.
- Write and test policies for select, insert, update and delete separately as applicable.
- Test anon, authenticated owner, authenticated non-owner and service-role behavior relevant to the feature.
- Never put the service-role key in browser code, public environment variables or logs.
- Keep migrations versioned. Prefer additive, backward-compatible migrations; document rollback or recovery for consequential changes.
- Validate Storage bucket policies, signed URL behavior, file type/size constraints and ownership.
- For Edge Functions, validate authentication, authorization, CORS, input, retries, idempotency and secret handling.
- Do not create new projects, upgrade plans or enable paid add-ons without Gala's approval (ZERO_SPEND).
- Use generated database types when present; regenerate them after schema changes if the project workflow supports it.

## GitHub
- Work in a branch for material changes. Keep commits coherent and do not commit secrets or generated clutter.
- Inspect `.github/workflows` before changing CI/CD.
- Protect the main branch through review/status checks where the repository governance allows it.
- In every handoff, identify changed files, migrations, environment requirements, test evidence and rollback concerns.

## Netlify
- Inspect `netlify.toml`, build command, publish directory, functions and redirects before editing deployment behavior.
- Keep production secrets in Netlify environment management, not in repository files.
- Validate SPA redirects or Next.js adapter behavior according to the detected framework.
- Production deploys: the first production release and any domain/DNS change are RED (Gala approves). Do not enable paid features or exceed free-tier limits.
- Use deploy previews for UI/flow review when available. A successful build is not proof that auth, database or real integrations work.
- Define post-deploy smoke routes and rollback conditions.

## Lovable handoff
When Lovable is part of the workflow, give it bounded, implementation-ready instructions: objective, existing stack, files/components likely affected, design tokens, states, responsive behavior, constraints, acceptance criteria and tests. Require it to preserve Supabase connections and avoid replacing architecture without justification. Review the resulting diff in Claude Code before release. Lovable messages consume workspace credits: stay within free credits and never buy credits or upgrade without Gala's approval. Never send secrets, credentials or personal data classified above internal by G0 DATA_CLASSIFICATION to Lovable.

## Application families
### Marketplace and sports platforms
Design role-based journeys for athlete, agent, club, academy, scout, coach and university only when in scope. Model visibility, verification, messaging, discovery, opportunity status, consent and anti-spam controls. Keep Europe (PRJ-TGA-EU) and USA/NCAA (PRJ-TGA-US) requirements separated; do not assume one workflow or compliance model fits both. Athlete data may involve minors: treat profiles, messaging and consent as legally sensitive. LEG-12 applies and blocks release until qualified counsel signs off.

### AI workforce and agent products
Expose what the agent will do, required permissions, tool activity, evidence, approval gates, costs/limits, failure recovery and audit history. Never present an AI-generated assertion as verified evidence.

### Investment and finance products
Separate education, analysis and simulation/paper trading. GALA Capital OS (PRJ-CAP) operates at 0 EUR with no real money: real-money execution is out of scope, and any step toward it is RED (`real_money_investment`) and needs Gala's explicit approval plus regulated-provider boundaries and legal review. Show source, timestamp, uncertainty, assumptions, fees, risk, position sizing limits and what could invalidate the analysis. Do not promise returns.

### B2B SaaS and compliance tools
Optimize for time-to-value, clear roles, audit trails, exportability, permissions, retention and evidence. Design exception workflows, not only the happy path.
