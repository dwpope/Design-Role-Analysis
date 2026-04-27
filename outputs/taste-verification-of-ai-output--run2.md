## Lens
Taste verification of AI output

## Claim
A trained designer functions as a calibrated error-detector whose judgment compresses ambiguous, multi-dimensional quality signals (hierarchy, rhythm, tension, affordance coherence) into a binary ship/no-ship gate that a non-designer operator cannot reliably replicate.

## Mechanism
Design quality is not a single axis but a high-dimensional surface: typographic hierarchy, spatial rhythm, color contrast ratios, interaction affordance consistency, information density calibration, and dozens of others — all evaluated simultaneously and relative to context. A designer who has internalized thousands of critiqued artifacts operates as a lossy compressor: they can look at a screen and flag "the visual weight of this secondary action is competing with the primary CTA" without decomposing the reasoning into explicit rules. This is not mystical; it is pattern-matched perceptual expertise, the same mechanism that lets a radiologist spot a tumour a resident misses. The operational act is: inspect AI output, identify deviations from a learned internal model of "correct for this context," and either reject, specify corrections, or approve. The cost advantage over a non-designer is speed and reliability — the designer reaches the correct verdict in seconds with high consistency, while the non-designer either misses the defect or takes 10x longer consulting checklists and reference material.

## Capability gap
A competent non-designer with a style guide can catch violations of explicit rules (wrong color token, incorrect spacing value). They cannot reliably catch **emergent quality failures** — cases where every individual element is technically correct but the composition is wrong: competing focal points, rhythm breaks across a scrolling flow, tonal mismatch between illustration style and UI density. These failures are detectable only by comparing the artifact against a high-resolution internal model that takes years of deliberate practice to build. The gap is not knowledge of rules but calibration of judgment under ambiguity.

## Breakage conditions
- AI output quality rises to the point where emergent composition failures occur less than ~2% of the time, making dedicated verification economically unjustifiable versus spot-checking.
- Automated design-lint tooling (layout scoring, attention-map prediction, A/B-tested quality classifiers) reaches sufficient accuracy to flag composition-level defects programmatically, replacing perceptual judgment with measurement.
- The organisation's quality threshold drops — "good enough" becomes the explicit standard, and the marginal revenue from catching the remaining defects falls below the cost of the reviewer.

## Attack
The weakest assumption is that emergent composition failures are frequent and costly enough to justify a dedicated human gate. Current frontier models already maintain internal coherence across complex layouts most of the time, and that capability is improving on a steep curve. Within 18 months, vision-model-based QA pipelines will score compositions against learned distributions of high-quality designs, replicating exactly the "pattern-matched perceptual expertise" claimed as the moat — except at zero marginal cost per evaluation. The argument also confuses role with output: you don't need a "designer" to do verification; you need a person with calibrated judgment, and a product manager who has reviewed 500 shipped screens develops adequate calibration for 90% of decisions. This is self-serving reasoning: designers want to believe their perceptual skill is rare and durable, but the history of expert-judgment roles (typesetters, colour separators, audio mastering engineers) shows that tooling consistently narrows the gap to the point where only the top percentile of experts remain economically viable.

## Verdict
SURVIVES WEAKENED

## Residual value
A small number of designers retain value as calibrators-of-last-resort for high-stakes surfaces (onboarding, checkout, brand-defining moments), but the function shrinks by 60–80% as automated quality scoring and rising baseline AI coherence eliminate routine verification.
