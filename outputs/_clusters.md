## Cluster 1: Accountable Liability Node + Regulatory Interpretation
**Mechanism:** A human designer is needed in the decision chain because legal and regulatory systems require a named person who exercised professional judgment, can be deposed, and bears personal/organizational liability. The designer translates ambiguous regulatory text (WCAG, GDPR, FDA) into concrete UI decisions through adversarial interpretation — modeling the most hostile reasonable enforcement reading — and then signs off, creating an auditable rationale. AI cannot be a legal respondent; a non-designer lacks the domain fluency to identify where interaction design choices carry regulatory risk.
**Runs in this cluster:** accountability-and-liability runs 1–3, regulatory-and-compliance-adversarial-interpretation runs 1–3
**Survival pattern:** 0 SURVIVES INTACT / 6 SURVIVES WEAKENED / 0 COLLAPSES
**Strongest attack across the cluster:** The role conflates "designer" with "accountable human" — a compliance officer or product counsel paired with AI regulatory tooling can produce the same defensible sign-off at lower cost. No licensing regime for digital designers exists in most jurisdictions, so the "professional liability" framing projects a future that doesn't yet justify current headcount. The residual function compresses to ~0.2 FTE per regulated product.

---

## Cluster 2: Cross-Functional Constraint Integration + Political Navigation
**Mechanism:** The designer operates as a broker/translator across PM, engineering, legal, and research — stakeholders with misaligned incentives and contradictory constraints. Their value is not the artifact but the negotiation protocol: sitting in the room, detecting unstated political constraints, reading which requirements are actually negotiable, and encoding a compromise into a concrete interface proposal that forecloses further debate. This requires persistent organizational memory (who blocked what last quarter and why), accumulated trust capital across departments, and the professional standing to present resolutions as neutral expert judgment rather than one faction's preference.
**Runs in this cluster:** coordination-surface runs 1–3, organisational-politics runs 1–3, labor-market-structure runs 1–3
**Survival pattern:** 0 SURVIVES INTACT / 9 SURVIVES WEAKENED / 0 COLLAPSES
**Strongest attack across the cluster:** This describes a programme manager with Figma skills, not a design function. The political brokering is real but not design-specific — a strong PM or TPM with AI-generated artifacts performs the same stakeholder navigation. Designer authority in most orgs derives from production monopoly ("only design can make the mockup"), and once anyone can generate credible counter-proposals in minutes, the leverage evaporates. The function survives as one senior seat per product area, not a team.

---

## Cluster 3: Calibrated Perceptual Quality Gate
**Mechanism:** A trained designer functions as a high-dimensional error classifier — detecting emergent composition failures (competing focal points, rhythm breaks, tonal mismatches) that pass individual-element checks but fail as a whole. This is pattern recognition built from thousands of hours of deliberate practice evaluating artifacts against production outcomes, analogous to a radiologist detecting anomalies a generalist misses. The gap is that non-designers lack the perceptual resolution to notice relational errors, and the judgment cannot be fully externalized as a checklist because the failure modes are interaction effects between dimensions.
**Runs in this cluster:** taste-verification-of-ai-output runs 1–3
**Survival pattern:** 0 SURVIVES INTACT / 3 SURVIVES WEAKENED / 0 COLLAPSES
**Strongest attack across the cluster:** The designer's internal quality model may be calibrated to peer-aesthetic norms rather than business outcomes — most designers never close the loop between their craft judgments and measured conversion/retention impact. Within 18 months, vision-model-based QA pipelines scoring compositions against learned distributions of high-quality designs replicate this function at zero marginal cost. For products with sufficient traffic, A/B testing bypasses the need for pre-ship quality judgment entirely — statistical selection replaces human curation.

---

## Cluster 4: Upstream Problem Reframing / Out-of-Distribution Detection
**Mechanism:** The designer's irreducible value is recognizing when the problem itself is mis-specified — detecting that the team is building the wrong thing before production begins. This requires abductive reasoning across weak, contradictory signals (support ticket patterns, behavioral anomalies, analogies from unrelated domains) to reframe the problem, and it requires maintaining a persistent model of accumulated design debt and user mental models that no single AI session reconstructs. The cost of a wrong frame compounds through the entire downstream pipeline; a well-executed solution to a mis-framed problem wastes everything built on top of it.
**Runs in this cluster:** out-of-distribution-problems runs 1–3, temporal-sequencing runs 1–3
**Survival pattern:** 0 SURVIVES INTACT / 6 SURVIVES WEAKENED / 0 COLLAPSES
**Strongest attack across the cluster:** If AI collapses production cost by 5–10x, the ROI of upfront problem-framing shrinks proportionally — you can afford to be wrong more often and test multiple framings in parallel rather than paying a human to get it right the first time. The "abductive reframing" skill is also unfalsifiable in practice: the designer claims credit for problems avoided, which can never be measured against the counterfactual. The function is real but justifies one senior strategist per product area on fractional engagement, not a standing team.

---

**Cross-cluster note:** All 24 runs returned SURVIVES WEAKENED with no INTACT or COLLAPSES verdicts. Every cluster converges on the same residual shape: the mechanism is real, but it justifies 1 senior person (often fractional), not a scaled design organization. The production layer beneath all four mechanisms is what collapses uniformly.
