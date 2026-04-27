## Lens
Out-of-distribution problems

## Claim
A human designer's irreducible value is the ability to recognize when the problem itself is mis-specified—when the team is solving the wrong problem—and to reframe it before resources are committed to a well-executed wrong answer.

## Mechanism
AI design agents optimize within a problem space as defined by their prompt, training distribution, and evaluation criteria. When a product team encounters a situation that falls outside the distribution of previously successful patterns—a new market behavior, a regulatory shift that changes user mental models, a competitive move that invalidates existing UX conventions—the system needs someone who can notice that the current framing is wrong, not just produce better artifacts within it. The designer does this by maintaining a continuously updated model of user context that is assembled from direct observation (field visits, usability sessions, support ticket triage) and then pattern-matching that messy, contradictory signal against the team's stated assumptions. The specific action is: halting production on a spec that passes every stated acceptance criterion but solves a problem the user no longer has, and substituting a reframed problem definition. This is adversarial to the workflow—it increases short-term cost—which is precisely why it requires a role with organizational standing rather than a tool that optimizes for the objective it was given.

## Capability gap
An AI agent, even with access to analytics and user feedback corpora, operates on the objective function it was handed. A competent non-designer operator can prompt the AI to explore alternatives, but they lack the trained perceptual skill to detect *which* weak signals in qualitative data indicate a fundamental framing error versus ordinary noise. This is not intuition—it is a learned discriminative ability built from hundreds of hours of watching real users fail in ways that contradict the team's model. The non-designer doesn't have the reps, so they don't know which anomalies to escalate.

## Breakage conditions
- AI agents gain the ability to autonomously initiate problem-reframing by monitoring live user behavior streams and flagging distributional shifts against the product's implicit assumptions, without being prompted to do so.
- The organization builds sufficient instrumentation (continuous unmoderated testing, sentiment analysis, behavioral anomaly detection) that framing errors surface through dashboards rather than human observation.
- The frequency of true out-of-distribution problems drops because the product domain stabilizes and novel disruptions become rare (mature market, regulated category).

## Attack
This argument rests on the assumption that framing errors are frequent enough and costly enough to justify a permanent headcount rather than an on-demand consultant or a quarterly audit. In most product organizations, genuinely out-of-distribution problems occur a few times per year—not per sprint. A COO would rightly ask: why do I need a $180K/year salaried role waiting around for rare events when I could retain a senior design strategist for 20 hours a quarter at lower total cost? Furthermore, the "trained perceptual skill" claim is unfalsifiable as stated—there is no accepted metric for problem-reframing accuracy, so designers cannot demonstrate they actually outperform a sharp PM with the same user exposure. This may be confusing the *role* (person who sits in research sessions) with the *output* (a reframed problem statement), and there is no structural reason a PM or researcher couldn't produce the same output given the same inputs.

## Verdict
SURVIVES WEAKENED

## Residual value
The reframing function is real but does not justify a full-time production designer—it justifies a senior strategist on fractional engagement, collapsing the permanent team size by roughly the 3x the COO suspected.
