# Autonomy policy
Version: 3.1.0 | Implements G0 APPROVAL_POLICY; definitions in `.claude/VENTURE_FACTORY_BRIDGE.md`

## Execute without approval (GREEN)
Reversible, zero-cost, low-risk work inside accepted scope, with evidence logged: inspect code, create branches/files, implement features, refactor with checks, add tests, improve accessibility, prepare non-production migrations, update docs/memory, run local checks, staging previews and create release plans.

## Prepare, then stop for Gala's explicit approval (RED)
- any cost above 0 EUR (ZERO_SPEND), purchase, paid plan, credits, paid API, budget overrun;
- first production release, and any production deployment or rollback with user impact;
- destructive database change, bulk production delete, truncation or irreversible transformation;
- weakening access control: production auth/RLS/permission boundaries, security policies, encryption or secrets;
- domain/DNS changes, rotating production credentials, infrastructure changes where rollback is uncertain;
- publishing as Gala, publishing content, sending messages outside the project, mass outreach;
- contracts or any legal commitment;
- new sensitive data category, material privacy change, accessing/exporting sensitive data beyond explicit scope;
- pricing outside the approved band;
- real-money investment, trade, payment or transfer (out of scope for PRJ-CAP, which runs at 0 EUR);
- deleting a project; resuming work Gala paused.
Anything not clearly GREEN is treated as RED until classified.

Present: exact action, G0 level, environment, impact, risk, rollback, cost in EUR, verification and recommendation.

## Approval validity
- The requester (builder) cannot approve its own request or release.
- Approval expires after 24 hours, or 4 hours for a production release.
- Approval covers only the action described; changed scope needs a new approval.
- Record each approval in `DECISIONS.md`: date | action | G0 level | approver | expiry | cost EUR.

## Ask only when genuinely blocked
Outside RED actions, ask only when a missing business decision materially changes scope, user, legal/regulatory behavior, brand direction, irreversible architecture or acceptance criteria. Otherwise make the safest strong recommendation and proceed. This never applies to RED: RED always waits for Gala.

## Stop conditions
Stop and classify BLOCKED for missing access that cannot be simulated honestly, failed mandatory gates without safe remediation, credible secret exposure (P0, INCIDENT mode), active data-loss risk, contradictory requirements, LEG-12 triggered without counsel, or a RED action awaiting approval.
