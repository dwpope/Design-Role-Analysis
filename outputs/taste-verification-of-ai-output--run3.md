## Lens
Taste verification of AI output

## Claim
A trained designer functions as a calibrated error-detector whose judgment compresses ambiguous, multi-dimensional quality trade-offs into a reliable accept/reject signal that non-designers systematically fail to produce at equivalent accuracy.

## Mechanism
Design output has a correctness surface that is high-dimensional and non-linear: spacing, color relationships, type hierarchy, motion timing, information density, and platform convention all interact simultaneously. A designer with thousands of hours of deliberate evaluation has built an internal model that detects when these interactions produce a coherent result versus a superficially plausible but subtly wrong one — the equivalent of a trained sommelier identifying a flawed wine that an untrained person would drink without complaint. The operational act is *classification under ambiguity*: the designer looks at AI output, compares it against an internalized distribution of "correct" solutions weighted by context (brand, audience, platform, intent), and flags deviations that fall outside acceptable tolerance. This is not aesthetic preference — it is pattern-match accuracy built through supervised learning on real production outcomes (shipped products, measured engagement, observed user confusion). The claim is that this classifier is expensive to replicate because the training data is embodied and the loss function is partially tacit.

## Capability gap
A non-designer operator reviewing AI output lacks the resolution to distinguish between "looks good" and "is good." Specifically, they cannot reliably detect second-order failures: a layout that passes a first-glance check but creates incorrect visual hierarchy, a color pairing that meets contrast requirements but signals the wrong emotional register for the product context, or motion timing that is smooth but creates a perceived latency increase. The gap exists because the evaluation requires simultaneous multi-axis judgment under time pressure, and calibrating that judgment requires exposure to thousands of success/failure pairs with outcome feedback — training that non-designers have not undergone and that cannot currently be transmitted as a checklist or rubric without losing the interaction effects between dimensions.

## Breakage conditions
- AI systems develop reliable self-evaluation on design quality (comparable to code linting but for visual/interaction coherence), eliminating the need for an external human classifier
- Organizations adopt rigorous A/B testing and automated quality metrics that substitute measured outcomes for expert judgment, making the designer's internal model redundant against empirical signal
- The cost of occasional second-order design failures drops below the cost of maintaining a human verification layer — i.e., "good enough" design becomes genuinely good enough for business outcomes

## Attack
The weakest assumption is that the designer's internal quality model is actually calibrated to business outcomes rather than peer-aesthetic norms. Most designers have never closed the loop between their quality judgments and measured user/business impact — they are optimizing for a proxy (perceived craft quality) that may correlate weakly with the metric the COO cares about (conversion, retention, NPS). This means the "calibrated error-detector" may be a very expensive pattern-matcher tuned to signals that don't matter at the margin. Furthermore, this is textbook role-preservation reasoning: designers have a professional identity investment in believing their perceptual acuity is rare and irreplaceable, when in practice a product manager with a curated reference library and a structured evaluation rubric gets to 85% of the same accuracy — and the remaining 15% may not be worth the salary delta. Within two years, multimodal AI models evaluating their own output against brand guidelines, heuristic rubrics, and historical performance data will close most of this gap, reducing the human to a spot-check role that does not require a full-time headcount.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer retains value as an intermittent auditor and calibration source for AI quality systems, but not as a continuous verification layer — a fractional role, not a full seat.
