## Lens
Out-of-distribution problems

## Claim
A human designer is the lowest-cost failure detector when a product encounters a situation outside its training distribution — novel user populations, unprecedented regulatory shifts, or platform migrations with no historical analog.

## Mechanism
AI design agents optimise within a learned distribution: past user flows, existing component libraries, tested interaction patterns. When the problem space shifts discontinuously — say, your fintech product must suddenly serve users with court-mandated financial guardians, or your input paradigm changes from touch to spatial — the AI will produce outputs that are syntactically valid but semantically wrong. It will generate screens, apply patterns, and pass its own evaluation heuristics. The designer's function here is not production but **anomaly recognition**: identifying that the AI's confident output is solving the wrong problem. This requires maintaining a causal model of the user's actual situation and cross-referencing it against what the interface assumes, which depends on acquiring novel context the system was never trained on (field visits, regulatory readings, analogies from unrelated domains). The designer acts as an out-of-distribution classifier that the AI pipeline itself cannot provide because it cannot flag its own distributional blind spots.

## Capability gap
An AI + non-designer operator can execute known patterns and even recombine them. What they cannot do is recognise that a well-formed output is wrong *in context* when the context itself is unprecedented. The non-designer lacks the structured vocabulary of failure modes (cognitive load thresholds, learned helplessness patterns in onboarding flows, accessibility cliff edges) needed to articulate *why* the output fails before users encounter it. The cost of this gap isn't visible in production metrics until after damage — churned users, compliance violations, accessibility lawsuits — because the failure mode is "built the wrong thing correctly."

## Breakage conditions
- AI systems develop reliable self-calibration for epistemic uncertainty on novel design problems (i.e., they can flag "I'm extrapolating beyond my distribution" with actionable specificity)
- The organisation's problem space stabilises enough that genuinely out-of-distribution situations become rare (mature product, stable regulation, fixed platform)
- Non-designer operators accumulate enough structured design failure-mode knowledge through AI-assisted tooling that the vocabulary gap closes

## Attack
The weakest assumption is that out-of-distribution problems are *frequent enough* to justify a dedicated role rather than an on-call consultant. Most product teams ship incremental changes 95% of the time; genuine distributional shifts happen quarterly at best. A cost-focused COO would argue you're paying a full-time salary to catch events that happen four times a year — hire a fractional design advisor for those moments and let the AI + PM handle the rest. Furthermore, this argument conflates the *role* of anomaly detection with the *title* of designer; a sharp product manager with domain expertise performs this same function, and within two years, AI agents with explicit uncertainty quantification and retrieval-augmented context gathering will close most of the self-calibration gap described above.

## Verdict
SURVIVES WEAKENED

## Residual value
The function survives as a genuine need but not as a full-time headcount for most teams — it compresses into a fractional or embedded advisory role activated during high-ambiguity phases (new markets, platform shifts, regulatory breaks), not a standing production seat.
