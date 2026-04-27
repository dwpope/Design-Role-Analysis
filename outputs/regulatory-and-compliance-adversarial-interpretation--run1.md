## Lens
Regulatory and compliance adversarial interpretation

## Claim
A human designer is the accountable interpreter who translates ambiguous, evolving regulatory requirements into verifiable interface constraints before production begins.

## Mechanism
Regulations like WCAG 2.2 AA, GDPR Article 25 (data protection by design), PSD2 SCA, and sector-specific rules (FDA 21 CFR Part 11 for medical devices, DORA for financial services) impose requirements that are written in natural language with deliberate ambiguity — "appropriate technical measures," "clear and plain language," "easily accessible." A human designer performs adversarial interpretation: reading a regulation, identifying the range of plausible enforcement positions, and selecting a design constraint that satisfies the most aggressive reasonable reading. This is not applying a checklist — it is making a judgment call about legal risk under uncertainty, then encoding that judgment as a specific UI pattern, content hierarchy, or interaction flow. The designer then serves as the accountable decision-maker who can testify, in an audit or enforcement proceeding, to the reasoning behind a given design choice. AI can generate compliant-looking outputs, but it cannot own the liability chain or make the risk-appetite tradeoff that connects a business's regulatory posture to its interface decisions.

## Capability gap
An AI system cannot hold professional or legal accountability for a regulatory interpretation. When a regulator asks "why did you present the consent mechanism this way?" — someone must answer with a defensible rationale tied to the organisation's risk appetite, not a probability distribution. The designer functions as the human node that converts regulatory ambiguity into a committed design position the organisation can defend. A non-designer operator lacks the domain knowledge to recognise when an AI-generated interface technically passes an automated accessibility check but fails the spirit of the regulation (e.g., dark patterns that are WCAG-compliant but violate the EU Unfair Commercial Practices Directive). This requires simultaneous fluency in interaction design patterns, regulatory text, and enforcement precedent.

## Breakage conditions
- Regulation becomes machine-readable and deterministic (e.g., all requirements expressed as formal rules with no interpretive discretion), eliminating the need for human judgment in ambiguous cases
- Legal frameworks shift to accept AI-generated compliance rationales as sufficient for audit defence, removing the accountability gap
- A non-designer role (e.g., compliance officer with a design tool + AI copilot) can achieve equivalent regulatory interpretation at lower cost, collapsing the claim that design domain knowledge is necessary for the interpretation step

## Attack
The weakest assumption is that regulatory interpretation requires *design* expertise specifically, rather than *legal* expertise paired with an AI design tool. A compliance officer who understands enforcement precedent and can prompt an AI to generate three interface variants is arguably better positioned than a designer who reads regulations as a secondary skill. Within three years, agentic AI will run automated regulatory scans against draft interfaces, flag ambiguous areas, and propose alternatives with cited legal reasoning — reducing the interpretation task to a approve/reject decision any competent manager can make. The "accountability" argument is real but proves too much: it justifies *a human in the loop*, not *a designer* in the loop. This risks confusing the role (designer) with the output (defensible regulatory interpretation) when the output could be produced by a cheaper configuration of compliance expertise + AI production.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains value only in the narrow band where regulatory ambiguity intersects interaction-design complexity (e.g., consent flows, accessibility beyond automated checks, dark-pattern avoidance) — but the role compresses from "interpreter" to "reviewer" as AI regulatory tooling matures, and the function may migrate to compliance teams rather than remaining a design headcount.
