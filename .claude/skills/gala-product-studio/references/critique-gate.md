# Design critique: builder self-critique and independent release review

Two separate steps. The first is run by the builder. The second is run by a different session and is the only one that can support a release.

## Part A. Builder self-critique
Review the product as a hostile but fair design director before handing it to independent review. This is a self-check: it improves the work but never counts as the release verdict.

### Pass 1: comprehension
Can a first-time target user explain what the screen is, what matters, and what to do next within five seconds?

### Pass 2: journey
Walk the critical task from entry to completion. Count avoidable decisions, fields, clicks, context switches, dead ends, and unclear consequences.

### Pass 3: states
Attempt invalid input, empty data, slow response, denial, expired session, duplicate submission, partial failure, and cancellation where relevant.

### Pass 4: trust
Challenge claims, AI recommendations, prices, totals, permissions, privacy, destructive actions, and irreversible effects. Confirm that consequences and recovery are clear.

### Pass 5: visual craft
Inspect hierarchy, alignment, rhythm, density, typography, contrast, component consistency, content quality, icon alignment, chart legibility, and motion purpose.

### Pass 6: distinctiveness
Remove the logo mentally. If it looks interchangeable with a generic SaaS template, revise the composition, language, interaction model, or brand system without harming usability.

### Pass 7: implementation reality
Check whether the design can be built with available data, stack, timeline, accessibility requirements, component architecture and ZERO_SPEND (no paid assets, plans or libraries without Gala's approval). Flag fake data assumptions and expensive one-off behavior.

### Self-critique output
List findings with severity P0–P3, evidence, remediation and retest condition. Fix P0/P1 before requesting independent review.

## Part B. Independent release review
Required before any user-facing release, external demo, "launch-ready" claim or DONE on release-bound work.

- Reviewer: a separate Claude session that did not build the work. AG-A11Y for visual, UX and accessibility (G0 VISUAL_VALIDATION); AG-QA for evidence and functional QA; AG-SEC when security, privacy or legal controls apply.
- Input: the build's evidence records, routes/states inventory and the applicable G0 checklists (VIS, PRV, LEG). The reviewer re-runs or re-observes critical checks rather than trusting the builder's summary.
- Legal block: if LEG-12 is triggered and no qualified counsel has signed off, the verdict on release is BLOCKED regardless of design quality.
- The builder cannot approve the release. RED releases (for example first production release) still need Gala's explicit approval after a PASS.

## Verdict
Use PASS, PASS WITH CONDITIONS, or FAIL, as defined in `venture-factory-bridge.md`:
- PASS WITH CONDITIONS only when every open item is P2/P3 and recorded in KNOWN_ISSUES.md with owner and retest condition; never for a G0 critical control.
- Any unresolved P0/P1, critical journey, authorization, money, accessibility blocker, required check NOT_RUN or fabricated evidence forces FAIL.
List evidence IDs, severity, exact remediation, owner or dependency, and retest condition.
