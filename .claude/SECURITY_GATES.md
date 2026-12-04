# Security gates
Version: 3.1.0

Use least privilege, deny by default, server-side enforcement, secure secret storage, minimal data collection and auditable privileged actions.

For Supabase: verify RLS per exposed table and operation; test anon, owner, non-owner/cross-tenant and trusted server roles as applicable; review views, RPC, Storage and Edge Functions independently; keep service-role keys server-side only; version migrations; test ownership and tenant changes.

For AI agents: scope tools/data, protect external-content boundaries, cap time and keep spend at 0 EUR (ZERO_SPEND), require approval for consequential actions, log evidence, allow cancellation and design retry/idempotency.

For financial capabilities: separate research and paper trading. Real-money execution is out of scope and RED (PRJ-CAP runs at 0 EUR). If Gala ever lifts that in writing, require regulated-provider boundaries, step-up auth, order preview, explicit confirmation, fees, limits, timestamp/staleness, idempotency, audit log, reconciliation, failure recovery and kill switch.

If a live credential or credible unauthorized path appears, treat it as P0 and enter INCIDENT mode, notify Gala immediately, avoid spreading the secret, preserve useful evidence, contain safely and require approved rotation/remediation.
