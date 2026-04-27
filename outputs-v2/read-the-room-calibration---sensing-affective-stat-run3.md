## Lens
Read-the-room calibration — sensing affective state of stakeholders and adjusting proposals in the moment

## Claim
A human designer functions as a real-time affective sensor during stakeholder reviews, detecting micro-signals of discomfort, confusion, or political tension and dynamically re-sequencing or reframing proposals before resistance crystallises into a "no."

## Mechanism
Design decisions in organisations are not approved on merit alone — they pass through rooms where a VP's silence means disagreement, where engineering's crossed arms signal scope anxiety, where a PM's enthusiastic nodding masks the fact they haven't secured buy-in from their own leadership. The designer performing read-the-room calibration is processing multimodal cues (tone shifts, gaze patterns, posture changes, conversational tempo) in a shared physical or video context, then making sub-second decisions: skip the controversial slide, reframe the interaction model as an iteration rather than a replacement, surface the unstated objection as a question before it becomes a veto. This is not persuasion in the abstract — it is a closed-loop control system where the sensor (reading affect), the processor (mapping affect to organisational risk), and the actuator (modifying the proposal delivery) are all operating within a single meeting window. The output is not a design artifact; it is an increased probability that a good-enough design ships rather than stalling in review.

## Capability gap
AI cannot currently occupy the same social context as stakeholders with agency to observe, interpret, and act on affective signals in real time. Even with camera feeds and sentiment models, the gap is threefold: (1) AI lacks persistent relational models — it doesn't know that this specific VP always deflects when she disagrees, or that this engineer's "sounds good" means he'll file a blocking bug later; (2) AI cannot autonomously decide to deviate from the prepared presentation flow and improvise a reframing without explicit human delegation of that authority; (3) a non-designer operator could theoretically read the room but lacks the design-domain fluency to know *which* concessions are cheap (corner radius, motion timing) and which are structurally compromising (navigation model, data hierarchy), so their real-time adjustments risk giving away load-bearing decisions to reduce social friction.

## Breakage conditions
- The designer works primarily asynchronously (e.g., remote-first culture with decisions made in documents/threads rather than synchronous meetings), eliminating the real-time feedback loop entirely.
- Organisational decision-making formalises into structured rubrics or scoring frameworks where affective signals are intentionally suppressed in favour of criteria-based evaluation.
- The non-designer operator accumulates enough design-domain knowledge through repeated AI-assisted cycles that they can distinguish cheap concessions from structural ones, collapsing the expertise differential.

## Attack
This argument smuggles in an assumption that synchronous, politically charged stakeholder reviews remain the bottleneck for shipping design work — but the trend in well-run orgs is toward async decision-making, documented rationale, and smaller blast-radius releases that don't need a room full of VPs to approve. You're describing a skill that is genuinely hard to automate, but you're conflating "hard to automate" with "valuable enough to fund a headcount." A competent product manager already does 80% of this room-reading as part of their core job; the marginal read-the-room value of a *designer specifically* only exists if design proposals are complex enough to require domain-fluent improvisation — and AI-generated options with clear tradeoff annotations may reduce that complexity to the point where a PM can navigate the room alone. This is also textbook role-justification reasoning: designers who've sat in hard meetings understandably believe that skill is rare and irreplaceable, but that's survivorship bias from memorable saves, not a systematic accounting of how often this capability actually changes outcomes versus being a nice-to-have.

## Verdict
SURVIVES WEAKENED

## Residual value
Retains value in orgs where high-stakes, synchronous, cross-functional reviews gate shipping decisions — but this is a shrinking surface, and it justifies a senior IC or design lead, not a team.
