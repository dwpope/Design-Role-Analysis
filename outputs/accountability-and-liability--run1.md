## Lens
Accountability and liability

## Claim
A human designer serves as the legally and organisationally accountable decision-maker whose sign-off converts AI-generated design output into a binding commitment the company can defend in regulatory, contractual, and litigation contexts.

## Mechanism
When a product ships a dark pattern, an inaccessible flow, or a UI that causes measurable user harm (financial loss, health misadventure, discriminatory exclusion), someone must be deposed, someone must explain the decision rationale in court, and someone must hold professional liability. AI systems cannot be named as respondents in regulatory proceedings, cannot testify, and cannot be held to a professional duty of care. The designer performs a specific operational function: they evaluate AI output against legal and regulatory constraints (ADA/WCAG compliance, GDPR consent flows, PSD2 payment friction requirements, COPPA age-gating), document why a particular design decision was made over alternatives, and sign off — creating an auditable chain of accountability. This is not review-as-taste; it is review-as-liability-absorption. The artefact they produce is not the design itself but the documented decision record that the organisation needs when something goes wrong.

## Capability gap
AI can generate compliant designs when given explicit rules, but it cannot assume legal responsibility for judgment calls in ambiguous cases — e.g., whether a consent flow is "sufficiently prominent" under GDPR Article 7, or whether a checkout flow constitutes an FTC-actionable dark pattern. These determinations require contextual judgment that will be scrutinised post-hoc by regulators who expect a named human to have exercised professional diligence. A non-designer operator lacks the domain-specific training to recognise where regulatory risk hides in interaction design (e.g., that a toggle's default state is a compliance decision, not just a UI choice), meaning they would systematically under-identify liability exposure.

## Breakage conditions
- Regulation evolves to accept algorithmic compliance certification (AI output audited by AI, with the vendor assuming liability via contract) — removing the need for a human in the accountability chain
- Insurance and indemnification products emerge that let companies transfer design-decision liability to AI vendors or underwriters, making the human sign-off economically redundant
- Courts and regulators establish precedent that "reasonable process" includes AI-only review with sufficient logging, eliminating the expectation of human professional judgment

## Attack
This argument confuses the ROLE of "accountable decision-maker" with the OUTPUT of "good design." You don't need a designer to hold liability — you need a compliance officer or product counsel who can read a checklist. Within three years, agentic AI will generate designs pre-validated against machine-readable regulatory rulesets (WCAG is already largely automatable; GDPR consent patterns are templateable), and the residual ambiguous cases will be legal judgment calls that belong to lawyers, not designers. The designer here is functioning as an expensive, under-qualified compliance proxy — a role that either gets absorbed by legal teams or automated by AI agents with regulatory tool-use. This is a designer arguing they should be kept because someone has to sign the paper, which is the weakest possible justification for a design salary.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains near-term value as the only role combining interaction-domain expertise with accountability exposure, but this is a shrinking window as regulatory tooling matures and liability shifts contractually to AI vendors — the role converges toward a compliance function, not a design function.
