## Lens
Temporal sequencing — problem framing before generation

## Claim
A human designer's non-replicable value lies in deciding what problem to solve and how to constrain the solution space before any artifact is generated.

## Mechanism
Design production (layouts, screens, systems) is downstream of a framing act: selecting which user behavior to change, deciding what tradeoffs are acceptable (e.g., conversion vs. comprehension), and defining the constraints that make a generated output evaluable as good or bad. This framing requires synthesizing ambiguous, often contradictory inputs — business strategy, technical debt reality, user research signal, regulatory context — into a single actionable brief that didn't exist before. The designer is not "making the thing" but constructing the evaluation function against which all generated candidates are judged. Without a well-formed problem frame, an AI generates plausible but undirected output, and a non-designer operator lacks the pattern library of failure modes (dark patterns that convert short-term but destroy retention, accessibility violations invisible to the untrained eye, interaction models that break at edge-case device/context combinations) to set constraints that prevent expensive downstream rework.

## Capability gap
An AI given a prompt generates *within* a problem space; it does not interrogate whether the problem space is correctly bounded. A competent non-designer operator can evaluate outputs against explicit criteria but cannot reliably detect *missing* criteria — the constraint that was never stated, the user segment that was never considered, the second-order effect on an adjacent workflow. This gap exists because problem framing is abductive (inference to the best explanation from incomplete data), not deductive or generative, and it requires maintaining a persistent model of the product's accumulated design debt and user mental models that no single-session AI interaction reconstructs.

## Breakage conditions
- AI develops persistent, updatable product-context memory that survives across sessions and autonomously flags missing constraints by cross-referencing analytics, support tickets, and prior design decisions
- Non-designer operators accumulate enough reps evaluating AI output that they internalize the failure-mode pattern library currently held by trained designers (the "operator learns on the job" path)
- The cost of generating-then-discarding bad outputs drops so low that brute-force enumeration plus user testing replaces upfront framing — you don't need to frame the problem well if you can test 500 variants in production cheaply

## Attack
The weakest assumption is that problem framing is durably expensive to automate. Within three years, agentic AI with persistent memory, access to analytics pipelines, and retrieval over prior design decisions will construct problem frames by pattern-matching against the organization's own history — not perfectly, but at 80% quality, which is where most in-house designers already operate. The argument also conflates the *role* (designer as problem-framer) with the *output* (a well-framed problem): if a product manager with an AI copilot can produce an equivalent brief by following a structured framework, the value isn't in the designer, it's in the framework. Finally, this smells like reasoning a designer wants to be true — "the hard part is the part I do before the visible work starts" is a classic knowledge-worker defense of headcount that conveniently locates value in the least auditable phase of the workflow.

## Verdict
SURVIVES WEAKENED

## Residual value
A senior designer (1 per product area, not a team of 5) retains value as the maintainer of the product's accumulated constraint model and the adversarial auditor of AI-generated problem frames — but this is a fraction of the current headcount and looks more like a product role than a traditional design role.
