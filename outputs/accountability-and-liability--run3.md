## Lens
Accountability and liability

## Claim
A human designer is the only actor who can bear personal professional liability for design decisions that cause measurable user harm, creating an irreplaceable accountability node in the decision chain.

## Mechanism
When a product ships a flow that causes harm — a dark pattern that triggers regulatory action, an accessibility failure that produces a lawsuit, a medical UI that leads to a dosing error — someone must be deposed, sanctioned, or held professionally responsible. AI systems cannot be named respondents in regulatory proceedings, cannot hold professional insurance, and cannot be cross-examined on intent. The designer functions as a **signing authority**: they review, approve, and take ownership of design decisions the way a licensed engineer stamps structural drawings. This is not about catching errors (tooling can do that); it is about creating a legally cognizable human in the causal chain who had the authority and duty to reject a harmful output before it shipped. The designer's actual work product here is not pixels but **auditable judgment under duty of care** — a decision log with a liable name attached.

## Capability gap
AI cannot assume legal or regulatory liability. A non-designer operator can technically approve designs, but lacks the domain-specific training to meet the standard of care that courts and regulators use to assess negligence. If a company routes design sign-off through an untrained operator, it increases corporate exposure because that person cannot credibly testify they understood the implications of what they approved. The designer's specialized knowledge is what makes their signature defensible — it is the difference between "we had someone look at it" and "a qualified professional reviewed it against known harm patterns and accepted the risk."

## Breakage conditions
- Regulation evolves to accept algorithmic audit trails as sufficient evidence of due diligence, removing the need for a named human reviewer
- Professional liability for design decisions shifts entirely to the corporate entity (as it largely has already in most non-regulated software), making individual designer accountability moot
- AI validation tooling becomes robust enough that a non-designer's approval, backed by automated accessibility/compliance checks, meets the legal standard of care in all relevant jurisdictions

## Attack
This argument leans heavily on a regulatory environment that **barely exists today** for most digital products. Outside medical devices, financial services, and EU accessibility law, there is no licensing regime for digital product designers and no personal liability standard — a PM or engineer signs off on shipping decisions routinely with no design credential. The argument is projecting a future where design becomes a regulated profession to justify current headcount, which is circular. Even in regulated domains, the actual liability sits with the company and its legal/compliance function, not with an individual designer. A $90K/year compliance analyst with AI-assisted audit tooling covers this need at a fraction of the cost of a senior product designer. This is textbook role-output confusion: the output is "defensible sign-off," and that output does not require a designer title.

## Verdict
SURVIVES WEAKENED

## Residual value
In the narrow set of regulated product domains (medical, financial, accessibility-law-exposed), a designer's domain expertise makes their sign-off legally stronger than a non-specialist's — but this justifies one careful reviewer, not a design team.
