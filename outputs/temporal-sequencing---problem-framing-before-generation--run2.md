## Lens
Temporal sequencing — problem framing before generation

## Claim
A human designer's primary value is in constraining the problem space *before* generation begins, because incorrect problem framing produces coherent but wrong outputs that are expensive to detect downstream.

## Mechanism
Design production is a search problem. The quality of outputs depends less on the generation step than on the constraints fed into it: which user segment matters most, which job-to-be-done is being served, which business metric is the binding constraint, which prior design decisions are load-bearing vs. vestigial. A human designer with domain-embedded judgment performs **problem triage** — collapsing ambiguous stakeholder inputs ("make onboarding better") into a ranked, falsifiable specification ("reduce time-to-first-value for SMB accounts from 14 days to 3 by removing the team-setup step"). This triage requires synthesising signals across user research, business strategy, and existing system constraints — signals that are distributed across conversations, unwritten norms, and organisational politics. The designer is not "being creative"; they are running a constraint-satisfaction process over partially-observable, socially-embedded information.

## Capability gap
An AI + non-designer operator can generate high-quality outputs *given a well-framed problem*, but cannot reliably detect when the problem itself is mis-specified. The non-designer lacks the pattern library of failure modes (e.g., recognising that a request to "add a dashboard" is actually a symptom of poor information architecture three levels up). Mis-framing produces outputs that pass surface review — they look correct, satisfy the literal brief, and only fail when they hit real users or create downstream coherence problems. The cost of a wrong frame is not a bad screen; it is weeks of building the wrong thing, discovered late.

## Breakage conditions
- AI systems gain the ability to autonomously interrogate stakeholders, access ambient organisational context (Slack, meetings, prior decisions), and propose alternative problem frames with calibrated confidence — reducing the information asymmetry that makes human triage necessary.
- Organisations adopt rigorous product specification practices (jobs-to-be-done frameworks, outcome-based briefs) that externalise the tacit framing work into structured artefacts a non-designer can maintain.
- The cost of generating-then-testing many framings in parallel drops below the cost of a human doing upfront triage — making "try all frames and measure" cheaper than "pick the right frame first."

## Attack
The argument quietly assumes that problem framing is a *design* skill rather than a *product management* skill. Most of what's described — stakeholder synthesis, constraint identification, outcome specification — is what a competent PM already does. The designer is claiming ownership of an upstream activity that overlaps heavily with an adjacent role. If the generation step is commoditised by AI, the rational move is to have PMs write tighter specs and let AI iterate, not to preserve a designer whose "framing" work is indistinguishable from product strategy. The weakest assumption is that mis-framing is expensive to detect: with fast AI generation and cheap prototyping, you can test three framings in the time it takes a designer to argue for one. The value isn't zero, but it's the value of *one good PM*, not a design function.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains value as a *systems-literate challenger* who catches mis-framed problems that PMs are too invested in to question — but this is a senior individual contributor role, not a department.
