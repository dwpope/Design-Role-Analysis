## Lens
Taste verification of AI output

## Claim
A trained designer maintains a calibrated internal model of quality thresholds that functions as an error-detection system for AI-generated design artifacts, catching failures that a non-designer operator systematically cannot identify.

## Mechanism
"Taste" here is defined operationally as: the ability to detect when a design artifact violates implicit quality constraints that were never specified in the prompt. This includes spatial rhythm errors (inconsistent optical spacing vs. mathematical spacing), tonal mismatches (a component that is technically "on brand" but contextually wrong for the user's emotional state at that point in a flow), and convention violations that signal low craft to the target audience. The designer is performing a classification task — pass/fail — against a learned distribution of "what ships at this quality bar" built from thousands of hours of deliberate practice evaluating and producing artifacts. This is not preference; it is pattern recognition over a high-dimensional feature space that the operator cannot articulate as a checklist and therefore cannot encode into a prompt or evaluation rubric.

## Capability gap
A non-designer operator lacks the learned perceptual vocabulary to notice failures in the first place — you cannot flag what you cannot see. Specifically: they miss relational errors (element A is fine, element B is fine, but A and B together create a visual hierarchy conflict), because detecting these requires simultaneous evaluation across multiple design dimensions (type scale, color weight, spatial density) that non-practitioners process sequentially if at all. Writing a comprehensive rubric to substitute for this judgment is itself a design skill, creating an infinite regress.

## Breakage conditions
- AI output quality crosses a threshold where remaining errors fall below the perception floor of the target end-user (i.e., the defects the designer catches no longer affect measurable outcomes)
- Multimodal AI models develop reliable self-critique against learned aesthetic distributions, making the external verifier redundant
- The organisation adopts A/B testing at sufficient volume and velocity that statistical selection pressure replaces individual quality judgment — taste becomes an optimisation problem, not a gating function

## Attack
The weakest assumption is that the errors a designer catches actually matter to business outcomes. If you A/B test AI-generated variants at scale, you bypass the need for pre-ship quality judgment entirely — selection replaces curation. The "infinite regress" argument (you need a designer to write the rubric) is a temporary gap, not a permanent moat; multimodal models trained on design critique datasets are already emerging, and within 2–3 years an AI critic reviewing an AI producer closes this loop without a human. This argument also confuses a *role* (designer as gatekeeper) with an *output* (correctly classified pass/fail decisions on artifacts) — the output is what matters, and it is automatable. Finally, this is exactly the argument a designer would construct to preserve their position: "only I can see the thing that's wrong, and I can't explain it to you" is indistinguishable from mystification of a learnable skill.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains short-term value as a cheaper-than-A/B-testing quality gate for low-traffic products where statistical selection is too slow to converge, but this is a shrinking niche, not a durable function.
