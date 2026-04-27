## Lens
Regulatory and compliance adversarial interpretation

## Claim
A human designer is the accountable interpreter who translates ambiguous, evolving regulatory requirements into verifiable interface-level constraints before pixels are produced.

## Mechanism
Regulations like GDPR, ADA/Section 508, the EU AI Act, PSD2, and HIPAA impose requirements that are written in natural language with deliberate ambiguity — "clear and plain language," "meaningful human oversight," "readily accessible." These requirements must be decomposed into concrete UI decisions: what constitutes "freely given" consent (dark pattern avoidance), whether a disclosure hierarchy meets "prominence" standards, or whether an interaction flow satisfies "strong customer authentication" without creating an accessibility barrier. The designer functions as an adversarial interpreter — someone who reads the regulation, reads the case law and enforcement guidance, models the most hostile reasonable reading a regulator could adopt, and then specifies interface behavior that survives that reading. This is not layout work; it is risk-modeling expressed through interaction design. The output is a set of auditable design decisions with documented regulatory rationale that legal can sign off on and engineering can implement.

## Capability gap
An AI generating UI from a prompt cannot perform adversarial regulatory interpretation because: (1) it has no liability exposure and therefore no incentive to model worst-case enforcement readings — it optimizes for the prompt, not for regulatory survival; (2) enforcement guidance changes faster than model retraining cycles and is often communicated through non-public channels (regulatory workshops, consent decree negotiations, sector-specific bulletins); (3) a non-designer operator lacks the interaction-design vocabulary to specify constraints precisely enough — they can say "make it GDPR compliant" but cannot specify that a cookie consent flow must avoid pre-ticked boxes, must not use interface interference patterns per EDPB Guidelines 3/2022, must treat "reject all" as equally prominent to "accept all," and must persist the rejection state without re-prompting within a session. The gap is the translation layer between legal risk and interface specification under adversarial conditions.

## Breakage conditions
- Regulation becomes machine-readable (e.g., standardized compliance schemas that AI can ingest directly as constraints), eliminating the need for human interpretation
- AI systems gain access to real-time enforcement actions, consent decrees, and regulatory workshop outputs, and can model adversarial regulator behavior reliably
- Liability frameworks shift so that the AI vendor or the platform (not the deploying organisation) bears regulatory penalty risk, removing the organisation's incentive to maintain an internal interpreter

## Attack
This argument conflates a *role* (designer-as-regulatory-interpreter) with a *capability* (regulatory interpretation). Nothing about reading EDPB guidelines and translating them into UI constraints requires design training — a compliance analyst with a Figma template library and an AI production tool could do this at lower cost. The "adversarial interpretation" framing sounds sophisticated, but in practice most regulatory UI compliance is checklist-driven: dark pattern taxonomies are already published, accessibility standards are already codified in WCAG with testable success criteria, and consent flow requirements are increasingly specified by regulators down to the button level. Within 18 months, agentic AI will ingest a regulatory checklist and produce a compliant flow faster than a designer reads the guidance document. The remaining edge cases — genuinely novel regulatory ambiguity — arise perhaps twice a year per product and can be handled by outside counsel plus a contract designer, not a full-time role.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains value as the person who owns the *mapping* between regulatory intent and interface behavior in genuinely ambiguous or novel enforcement contexts, but this is a fractional, episodic need — not a full-time production role.
