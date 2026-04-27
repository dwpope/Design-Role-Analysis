## Gap 1: Ambiguity Absorption / Decision Completeness
**Verdict:** ORTHOGONAL
**Reasoning:** Existing lenses cover high-level problem framing (Cluster 7) and cross-functional negotiation (Cluster 2), but neither addresses the exhaustive enumeration of interaction states (empty, error, loading, degraded, edge-case) at the implementation specification level. The mechanism here is janitorial completeness — making the 200 micro-decisions so downstream workers never block — not problem selection or stakeholder alignment.
**If orthogonal, the lens to run:** A human designer's value is producing specifications complete enough that engineers encounter zero undecided interaction-state questions during implementation — the exhaustive inventory of empty, error, loading, overflow, partial-permission, and edge-case states that no one else will systematically enumerate.

## Gap 2: Sacrificial Artifact Production
**Verdict:** RESTATEMENT
**Reasoning:** The organisational politics and stakeholder navigation cluster already covers "producing a political artifact that absorbs organisational tension into a visual/interactive form" and using design proposals as instruments of political negotiation. A sacrificial artifact is a specific tactic within that established mechanism — the difference is whether the artifact is designed to encode a compromise or designed to be killed, but the underlying function (using artifacts as political tools to manage stakeholder dynamics) is the same.

## Gap 3: Post-Ship Failure Forensics
**Verdict:** ORTHOGONAL
**Reasoning:** Every existing lens locates designer value upstream of shipping — problem framing, taste gating, coordination, political navigation. None addresses the post-ship diagnostic loop where the designer performs interaction-level causal analysis of why a shipped feature underperformed, distinguishing concept failure from execution failure from measurement failure. This is a genuinely different temporal position in the product lifecycle.
**If orthogonal, the lens to run:** A human designer's value is performing post-ship interaction-level forensic diagnosis — distinguishing whether a feature failed due to wrong concept, wrong execution, wrong measurement, or wrong timing — by replaying actual user behavior against the designed path and producing falsifiable causal accounts that competing explanations can be tested against.

## Gap 4: Disconfirmation Production
**Verdict:** RESTATEMENT
**Reasoning:** The out-of-distribution cluster already covers "halting production on a spec that passes every stated acceptance criterion but solves a problem the user no longer has" and redirecting teams away from wrong directions. The embodied trust cluster covers surfacing uncomfortable truths. Disconfirmation production combines these two existing mechanisms — detecting that assumptions are wrong (out-of-distribution) and having the standing to surface that evidence (trust/authority) — through the specific tactic of running unsolicited research, but the underlying value mechanisms are already represented.

## Gap 5: Option-Space Compression Under Time Pressure
**Verdict:** ORTHOGONAL
**Reasoning:** The taste verification cluster frames the designer as a quality gate performing pass/fail classification on individual artifacts. Gap 5 describes a categorically different operation: rapid structural clustering of a large option set to identify which candidates represent genuinely different design approaches versus cosmetic variations, then eliminating 90% without quality-evaluating them. The mechanism is fast categorical elimination based on structural similarity recognition, not quality assessment.
**If orthogonal, the lens to run:** A human designer's value in an AI-saturated production environment is compressing a combinatorial explosion of generated options by rapidly identifying which candidates are structurally distinct versus superficially varied, eliminating 90% of the space through heuristic pattern-matching without evaluating quality, so that decision-makers choose among genuinely different approaches rather than cosmetic variations.

## Gap 6: Organizational Slowdown Function
**Verdict:** ORTHOGONAL
**Reasoning:** Every existing lens argues designer value derives from the designer's skill, judgment, or relational capital. This lens argues value derives from the designer's mere structural existence in the process — the mandatory deliberation pause between idea and code that kills bad ideas through cooling-off time, independent of individual designer competence. No existing cluster addresses the value of process friction itself as the mechanism.
**If orthogonal, the lens to run:** A human designer's value is functioning as structural process friction — a mandatory deliberation pause between "idea" and "code" during which bad ideas die of natural causes — where the value is not the designer's judgment but the cooling-off period their presence imposes, and the measurable output is the rate of features that would have been shipped then immediately reverted.

## Gap 7: Learned-Behavior Debt Accounting
**Verdict:** ORTHOGONAL
**Reasoning:** The organisational form cluster covers spatial coherence across teams; no existing lens addresses temporal coherence — protecting the installed user base's learned behaviors (muscle memory, spatial expectations, mental models of hierarchy) from the team's desire for novelty. The mechanism is maintaining a switching-cost ledger across product versions, which is a relationship with historical users, not with current stakeholders or team members.
**If orthogonal, the lens to run:** A human designer's value is maintaining a running ledger of the existing user base's learned behaviors — gesture targets, navigation expectations, information hierarchy mental models — and pricing the switching cost imposed by proposed changes so the team makes relearning tradeoffs explicitly rather than treating each release as if users have no prior state.
