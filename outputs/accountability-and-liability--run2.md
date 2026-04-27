## Lens
Accountability and liability

## Claim
A human designer is the only actor in the production chain who can be held legally and organisationally accountable when a shipped product causes measurable harm — because accountability requires a named decision-maker who exercised professional judgment, not a prompt operator who accepted a generated output.

## Mechanism
When a product causes harm — an accessibility failure that violates the ADA, a dark pattern that triggers an FTC enforcement action, a medical device interface that contributes to a dosing error — regulators and courts trace liability to a human who made or approved the design decision. This requires someone who can testify to *why* a specific trade-off was made, demonstrate they evaluated foreseeable risks against known standards (WCAG, ISO 62366, GDPR Article 25), and show a documented decision trail. The designer functions as a licensed-engineer analogue: they don't just produce artifacts, they sign off on them against a body of professional knowledge about harm vectors. An AI generates options; a prompt operator selects among them. Neither act constitutes the professional judgment that liability frameworks demand. The designer's actual work product here is not the screen — it is the *defensible rationale* attached to the screen.

## Capability gap
An AI can generate compliant-looking outputs but cannot own the compliance determination. A non-designer operator lacks the domain-specific knowledge to identify which regulatory standards apply, how they interact (e.g., accessibility requirements conflicting with fraud-prevention flows), or where a generated design introduces novel risk not present in the training data. The gap is not production — it is *risk identification under ambiguity* combined with *personal accountability for the assessment*. Corporate liability requires a human in the decision chain; professional liability requires that human to possess relevant expertise.

## Breakage conditions
- Regulatory frameworks evolve to accept AI-generated compliance certifications without a named human professional (analogous to how automated tax filing reduced the need for accountants in simple cases)
- Standardised design-compliance tooling matures to the point where pass/fail is fully automatable — removing the judgment layer and reducing the role to checkbox verification any operator can perform
- Organisations accept the residual legal risk of shipping without a qualified human sign-off because the expected cost of liability (fines, lawsuits) is lower than the cost of employing the designer — a pure actuarial calculation

## Attack
This argument smuggles in an assumption that design decisions carry the same liability weight as engineering or medical decisions, but in most jurisdictions they don't — there is no "licensed designer" whose absence voids compliance. The real accountability bottleneck is legal counsel and the product owner, not the designer. A competent PM trained on relevant standards plus an AI compliance checker gets you 90% of the risk mitigation at 20% of the cost. The remaining 10% is insurable. This is also textbook role-preservation reasoning: designers *want* to be the accountability node because it justifies headcount, but organisations already ship products where no one with "designer" in their title reviewed the final output, and they survive litigation just fine.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains value in regulated industries (medical devices, financial services, accessibility-mandated products) where a documented expert-judgment chain is legally required or where liability exposure exceeds insurable thresholds — but in general software, the accountability argument alone does not justify the role.
