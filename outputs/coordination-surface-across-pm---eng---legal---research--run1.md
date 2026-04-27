## Lens
Coordination surface across PM / eng / legal / research

## Claim
A human designer uniquely maintains a single, authoritative interface specification that absorbs contradictory constraints from PM, eng, legal, and research simultaneously—functioning as a real-time conflict resolver across those surfaces.

## Mechanism
When PM demands a new onboarding flow, legal requires GDPR disclosure placement, eng flags a performance budget that rules out a modal stack, and research shows users abandon flows longer than three steps, these constraints are mutually contradictory. Someone must decide which constraint yields, by how much, and encode the resolution into a concrete artifact (screen, component, flow) that all four parties can evaluate against their own criteria. The designer holds the interface specification as a live document, negotiates trade-offs in synchronous sessions where ambiguity is high and stakes are asymmetric, and commits to a single proposal that externalises the conflict resolution for inspection. This is not "making things pretty"—it is maintaining a shared coordination object under competing pressures where no single stakeholder has authority to resolve the others' constraints.

## Capability gap
An AI given each stakeholder's constraints independently can generate candidate resolutions, but it cannot detect unstated political constraints (e.g., the VP of eng quietly refusing to allocate sprint capacity for a legal-mandated change), nor can it force a decision when stakeholders disagree on the weighting of constraints. The designer's role includes physically sitting in the room, reading the deflection, naming the actual blocker, and producing a revised artifact on the spot that makes the trade-off legible. The non-designer operator lacks the domain fluency to translate between "we need a 300ms interaction budget" and "that means this disclosure moves to a secondary screen, which legal must explicitly accept." Translation speed between domain-specific constraint languages at negotiation time is the bottleneck.

## Breakage conditions
- AI agents gain the ability to participate in multi-party synchronous negotiation with persistent memory of unstated organisational constraints (political context, not just technical context)
- Constraint languages across PM/eng/legal/research converge enough that a shared structured format (e.g., a machine-readable requirements spec) eliminates the need for a human translator
- Organisations shift to asynchronous constraint resolution via tooling (automated trade-off dashboards, simulation of user impact per constraint set), removing the synchronous negotiation surface entirely

## Attack
This argument smuggles in an assumption that cross-functional negotiation *requires* interface-domain expertise rather than generic facilitation skill. A competent product manager or technical program manager already does this coordination—the designer's presence is an artefact of the era when producing the resolution artifact (the mockup) was expensive. Once AI generates candidate resolutions in seconds, the coordination bottleneck shifts to *decision authority*, not *artifact production*, and decision authority was never the designer's to hold. You are describing a programme manager with Figma skills, not a design function. The "translation speed" claim is testable and likely to erode: within two years, an AI agent that ingests eng perf budgets, legal requirement docs, and research findings will produce trade-off matrices faster than any human, leaving only the political-sensing argument—which is a general organisational skill, not a design competency.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains value only as long as organisations run synchronous, high-ambiguity negotiations where the resolution must be encoded in an interface artifact in real time—a narrowing but non-zero set of decisions, likely concentrated at product-level strategy moments rather than feature-level execution.
