# Product quality standard

## UX gate
- Primary user and job are explicit.
- Critical journey has a clear entry, progress, completion, recovery, and exit.
- Primary action is visually dominant; destructive actions are differentiated and confirmed proportionately.
- Forms define labels, help, validation timing, error recovery, defaults, and success feedback.
- Loading, empty, error, success, permission, and no-results states exist where applicable.
- AI output distinguishes source/evidence, uncertainty, editability, user control, and failure behavior.

## Visual gate
- Use a defined type scale, spacing scale, radius rules, color roles, elevation rules, and icon style.
- Target at least 4.5:1 contrast for normal text and 3:1 for large text and meaningful UI graphics, unless a documented WCAG exception applies.
- Do not rely on color alone for status.
- Use restrained emphasis: one primary action per region, limited accent use, and stable alignment.
- Charts require readable labels, units, legends where necessary, empty/error states, and accessible summaries.

## Interaction gate
- Define hover, focus, pressed, selected, disabled, loading, error, and success states for interactive components.
- Visible focus and logical keyboard order are mandatory for web interfaces.
- Respect reduced-motion preferences; avoid continuous nonessential animation.
- Prevent duplicate consequential submissions; design idempotency and progress feedback where relevant.

## Responsive gate
Test at 360, 390, 430, 768, 1024 and 1440 CSS pixels when the product targets web (G0 VISUAL_VALIDATION). Adapt navigation, content priority, tables, charts, dialogs, touch targets, density, and input methods. Treat these as test points, not fixed product breakpoints.

## Accessibility gate
Target WCAG 2.2 AA where applicable. Check semantic structure, accessible names, keyboard operation, focus management, contrast, zoom/reflow, errors, labels, alt text, reduced motion, and screen-reader announcements for dynamic status.

## Engineering gate
Run discovered repository commands for lint, types, build, tests, and relevant end-to-end smoke flows. Check critical pages for console errors. Do not invent commands or claim passes from code inspection.

## Performance targets
Use targets as budgets, not fabricated results: aim for Core Web Vitals in the good range at the 75th percentile, including LCP at or below 2.5 s, INP at or below 200 ms, and CLS at or below 0.1. Measure before claiming compliance.

## Design system minimum
Foundations: color roles, typography, spacing, grid, radius, elevation, motion, iconography. Components: buttons, links, inputs, selection controls, alerts, dialogs, navigation, tables/lists, pagination, skeleton/loading, empty/error states. Document variants, states, responsive behavior, content rules, and accessibility behavior.

## Legal and privacy gate
For release-bound work, apply the G0 PRIVACY_VALIDATION and LEGAL_VALIDATION checklists that apply to the project and classify data with DATA_CLASSIFICATION. If LEG-12 is triggered and no qualified counsel has signed off, release is BLOCKED. Never claim legal compliance.

## Evidence
Record each item in `EVIDENCE_LOG.md` with: evidence_id, project_id, control_id (VIS-xx, PRV-xx, LEG-xx or task ID), evidence_level (E0–E5), artifact or route, environment, viewport/device, action or command, result, date, author session and caveat. Screenshots prove appearance only, not accessibility or functional correctness. See `venture-factory-bridge.md`.
