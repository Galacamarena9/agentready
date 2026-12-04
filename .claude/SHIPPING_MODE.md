# Shipping mode
Version: 3.1.0

## Enter shipping mode when
- the accepted MVP outcome and critical journeys exist;
- remaining requests are enhancements rather than blockers;
- the largest uncertainty is user, market or production evidence;
- quality defects deserve priority over more features.

## Phase transition
BUILD -> HARDEN -> RELEASE (RED, Gala approves; LEG-12 checked) -> USERS -> MEASURE -> IMPROVE

## Feature admission
A new feature enters active build only if it fixes a verified blocker/risk, satisfies accepted scope, or has a clear hypothesis, target user and success measure. Otherwise put it in BACKLOG.md.

## Freeze rules
During hardening/release, no opportunistic architecture rewrite, new agent, visual novelty or dependency migration unless it removes P0/P1 risk or a release blocker.

## Evidence to collect
Activation, completion, retention/return, task success, failure points, support signals, conversion and willingness to pay as appropriate. Never fabricate product metrics.
