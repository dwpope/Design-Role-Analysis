## Lens
Out-of-distribution problems

## Claim
A human designer's irreducible value lies in recognizing when the problem itself is mis-specified — detecting that the team is solving the wrong problem before production begins — which is a classification task over novel, ambiguous, contradictory signals that falls outside any model's training distribution.

## Mechanism
Design problems arrive as business requests ("we need an onboarding flow for Feature X"), but the actual user problem is often orthogonal to the request. A senior designer performs abductive reasoning across weak, conflicting signals — a support ticket pattern, a sales call transcript, a metric that moved but shouldn't have, an analogy to a failure in a different product category — to reframe the problem before any interface is produced. This is not "research" in the sense of running a usability test (automatable); it is the upstream act of noticing that the test itself would be asking the wrong question. The designer constructs a problem frame, pressure-tests it against organizational constraints (technical debt, regulatory surface, channel conflicts), and makes a judgment call under irreducible ambiguity about which frame to commit resources to. The output is not a screen — it is a decision to *not* build three other things.

## Capability gap
AI systems generalize within distribution. Problem reframing requires operating *across* distributions: connecting a pattern from B2B SaaS churn data to a behavioral economics finding to an unrelated product's failure mode. A non-designer operator using AI tools can execute on a well-framed problem competently. They cannot reliably detect that the problem framing is wrong, because that detection requires a mental model of user behavior that is built through repeated exposure to the gap between what users say, what they do, and what the organization believes — and the skill to act on that dissonance politically (i.e., redirect a team that has already committed emotionally to a direction).

## Breakage conditions
- The organization's problem space becomes sufficiently narrow and stable that novel out-of-distribution problems rarely arise (e.g., a mature product in maintenance mode with well-understood users).
- AI systems gain reliable access to real-time behavioral telemetry + causal reasoning sufficient to autonomously flag problem-frame mismatches, reducing the reframing task to confirmation rather than generation.
- The cost of shipping the wrong thing and iterating drops low enough (due to AI-accelerated production) that correct problem-framing upfront loses its economic leverage — "just build both and A/B test" becomes cheaper than "think carefully first."

## Attack
The third breakage condition is the lethal one. The entire argument rests on the assumption that building the wrong thing is expensive. But if AI collapses production cost by 5–10x, the ROI of upfront problem-framing shrinks proportionally — you can afford to be wrong more often and course-correct faster. A cost-focused COO would note that this "abductive reframing" skill is unfalsifiable in practice: the designer claims credit for problems avoided, which can never be measured against the counterfactual. This has the structure of a protection racket — "you need me or bad things will happen" — and the same designer who claims this skill will resist any measurement framework that could disprove it. Finally, you don't need zero designers to capture most of this value; you need *one* senior person embedded in product strategy, not a design *team*.

## Verdict
SURVIVES WEAKENED

## Residual value
The problem-reframing function survives as a individual strategic role (1–2 senior practitioners per business unit), but not as justification for a scaled design organization — the production layer beneath it is what collapses.
