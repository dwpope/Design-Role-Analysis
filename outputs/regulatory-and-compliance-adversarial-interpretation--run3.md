## Lens
Regulatory and compliance adversarial interpretation

## Claim
A human designer is the only actor who can bear personal professional liability for interpreting ambiguous accessibility and data-presentation regulations into concrete interface decisions, because AI outputs carry no legal accountability and non-designer operators lack the domain fluency to identify where a regulation's intent diverges from its literal text.

## Mechanism
Regulations like WCAG 2.2 AA, the European Accessibility Act (EAA), HIPAA's "meaningful access" provisions, and FDA 21 CFR Part 11 UI requirements are written as outcome standards, not implementation specs. They say *what must be true* (e.g., "operable by users with motor impairments") but not *how* to achieve it in a specific product context. A designer functioning as a compliance interpreter performs three concrete acts: (1) mapping a regulation's intent onto the product's specific interaction model — deciding, for instance, that a drag-to-reorder pattern in a medical device UI violates the spirit of WCAG 2.1.1 even though a keyboard fallback technically exists but is undiscoverable; (2) making trade-off calls when two compliance obligations conflict (e.g., HIPAA minimum-necessary display vs. accessibility's requirement for sufficient information density); (3) signing off on the interpretation as a named, accountable professional in an audit trail, absorbing liability that cannot legally attach to an AI system or to a non-specialist operator who lacks standing to defend the interpretation under regulatory challenge.

## Capability gap
AI can flag known WCAG failures via automated testing (axe-core, Lighthouse) and generate compliant markup patterns. What it cannot do is perform *adversarial interpretation* — anticipating how a hostile auditor, plaintiff's counsel, or regulatory body would read an ambiguous clause against the organisation's specific product context. This requires constructing a theory of regulatory intent, weighing case law and enforcement patterns, and exercising professional judgment that produces a defensible written rationale. A non-designer operator can follow a checklist but cannot author the checklist for a novel interaction pattern, nor defend it under cross-examination or regulatory inquiry. The gap is not knowledge retrieval; it is accountable judgment under ambiguity with professional consequences for being wrong.

## Breakage conditions
- Regulations become prescriptive implementation specs (e.g., "all form inputs must use pattern X") rather than outcome-based standards, eliminating the interpretation layer.
- Legal frameworks evolve to accept AI-generated compliance attestations as sufficient, removing the need for a human signatory with professional liability.
- Automated accessibility and compliance testing reaches full coverage of intent-based (not just literal) violations, making adversarial interpretation redundant because the tooling catches everything a hostile auditor would.

## Attack
This argument smuggles in a heroic scope for "designer" that is actually performed by a compliance officer, legal counsel, or QA specialist in most regulated organisations — the designer is rarely the named signatory on an audit trail and almost never carries personal professional liability comparable to, say, a PE stamp in engineering. The actual compliance interpretation work is maybe 5% of a designer's role; you don't need a full design function to get it, you need one compliance-specialist contractor on retainer. Within three years, AI agents will ingest the full corpus of enforcement actions and case law, generate adversarial interpretations of novel patterns against specific regulatory frameworks, and produce defensible written rationales — the human just reviews and signs, which any trained operator can do. This is confusing the ROLE (designer) with the OUTPUT (compliant interface decisions), and it conveniently inflates the designer's job description to include quasi-legal work that justifies headcount.

## Verdict
SURVIVES WEAKENED

## Residual value
The interpretation-and-accountability function is real but belongs to a fractional compliance-design specialist role, not a full design team — it justifies approximately 0.2 FTE of human designer per regulated product, not the current staffing model.
