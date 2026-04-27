## Lens 1: Specification Completeness

### Claim
A human designer's value is producing interaction-state specifications exhaustive enough that engineers encounter zero undecided questions during implementation.

### Mechanism
Design production generates screens — happy-path mockups of what a feature looks like when everything works. The combinatorial space of *non-happy-path states* (empty data, partial permissions, timeout mid-action, overflow at extreme input lengths, degraded connectivity, concurrent edits) scales multiplicatively with feature complexity. A designer who has shipped similar features carries a mental checklist of state categories — not because they're more creative, but because they've previously watched engineers improvise bad answers to unspecified states at 11pm before a release. The designer's operational function is **systematic state enumeration**: walking every user-facing surface and forcing a binary decision (designed or explicitly deferred) for each cell in the feature × state matrix. The output is not pixels but a decision log that prevents engineering from making UX calls by default.

### Capability gap
An AI can generate screens for any state you name. A competent non-designer operator can prompt for "show me the error state." The gap is **knowing which states to name** — the unprompted recall of the full state taxonomy for a given interaction pattern. This is not creativity; it's a compressed lookup table built from accumulated implementation failures. A non-designer doesn't know to ask "what happens when the user has edit permission on the parent but not the child" because they haven't been burned by that omission before.

### Breakage conditions
- AI systems that can ingest a feature spec + component library + existing codebase and auto-generate the full state matrix without human prompting
- Standardized design-system tokens that encode state coverage requirements (e.g., every new component must ship with empty/error/loading/overflow variants by linting rule)
- Engineering teams that adopt interaction-state checklists as part of their own definition-of-done, making the designer's checklist redundant

### Attack
The "zero undecided questions" standard has never been met by any designer at any company — this is an aspirational description of a function that in practice catches maybe 60-70% of edge cases. More critically, this is a **checklist problem**, and checklist problems are exactly what LLMs excel at: given a feature description and a taxonomy of interaction states, generating the full matrix is a bounded enumeration task, not a judgment task. Within 18 months, an agent that ingests the component library, existing patterns, and API contract will generate state coverage that exceeds the median human designer's recall. You're describing a value that exists today only because nobody has bothered to automate it yet — it's a gap in tooling, not a gap in capability. The moment someone ships a Figma plugin or IDE extension that auto-generates the state matrix, this function evaporates.

### Verdict
COLLAPSES

### Residual value
The designer's accumulated failure-memory has value only until it's encoded into a reusable state-enumeration system — which is a tooling problem already being solved.

---

## Lens 2: Post-Ship Forensic Diagnosis

### Claim
A human designer's value is performing interaction-level forensic diagnosis that distinguishes wrong concept from wrong execution from wrong measurement from wrong timing by replaying actual user behavior against the designed intent.

### Mechanism
When a shipped feature underperforms, the default organizational response is to look at aggregate metrics (conversion dropped 4%) and generate unfalsifiable narratives ("users didn't understand the value prop"). A designer performing forensic diagnosis does something operationally distinct: they take session recordings or interaction logs, reconstruct the *intended* behavioral path (click A → see B → decide C), and identify the specific divergence point where actual behavior departed from designed behavior. They then produce competing causal hypotheses — was the concept wrong (users don't want this), was the execution wrong (users wanted it but couldn't find the button), was the measurement wrong (users completed the task but the funnel event didn't fire), or was the timing wrong (users need this in a different workflow moment)? The value is **differential diagnosis**: narrowing the failure space so the team doesn't waste a cycle "iterating" on the wrong layer.

### Capability gap
An AI can process session replays and surface aggregate behavioral patterns. A non-designer operator can identify that users dropped off at step 3. The gap is **holding the designed intent as a falsifiable model** — the designer authored the intended path and can articulate *why* each transition was expected to work, which makes divergences interpretable rather than merely observable. Without the designed-intent model, you see *what* users did but can't distinguish "the concept was wrong" from "the button was in the wrong place," because both produce identical behavioral data. The designer is the only person who can say "I expected users to interpret this element as X, and they interpreted it as Y, which means the failure is at the comprehension layer, not the motivation layer."

### Breakage conditions
- AI systems that can ingest design files + analytics + session replays and auto-generate differential diagnoses with falsifiable predictions
- Organizations that treat design intent as structured metadata (tagged to each interaction) rather than tacit knowledge in a designer's head, making the intent model machine-readable
- The diagnosis function being absorbed by product analytics teams who already own the data and learn enough interaction-design vocabulary to perform the same reasoning

### Attack
This is the strongest-sounding lens but it confuses **role with output**. The valuable output is a falsifiable causal account of feature failure. The question is whether that output requires a *designer* or merely someone trained in interaction-level reasoning. A senior product manager or UX researcher with access to the same session replays and a structured diagnostic framework (concept vs. execution vs. measurement vs. timing) can perform this analysis — and many already do. You're describing a *skill* that happens to currently live in the design function, not a skill that *requires* the design function. Furthermore, the "designer authored the intent" argument assumes intent is tacit. If intent is documented (as it should be in any well-run team), the diagnostic function is separable from the authoring function. An agentic AI that ingests documented design rationale + behavioral data + a diagnostic taxonomy will produce differential diagnoses that are at minimum competitive with a human designer's — and it will do so at the speed of the data pipeline, not the speed of a human reviewing session recordings.

### Verdict
SURVIVES WEAKENED

### Residual value
The forensic function survives only to the extent that design intent remains tacit rather than documented — which is an organizational failure, not a durable moat.

---

## Lens 3: Combinatorial Compression

### Claim
A human designer's value is compressing a combinatorial explosion of AI-generated options by rapidly identifying structural distinctness versus superficial variation, eliminating 90% of the option space through heuristic pattern-matching.

### Mechanism
When an AI generates 50 layout variations for a dashboard, a non-designer sees 50 different things. A designer with internalized structural categories (information hierarchy patterns, interaction model archetypes, density/scannability tradeoffs) can sort those 50 into 4-6 structurally distinct clusters in minutes by recognizing which variations differ only in surface treatment (color, spacing, type weight) versus which differ in *information architecture* (what's privileged, what's hidden, what's interactive). The operation is **dimensionality reduction on the design space**: projecting high-dimensional visual variation onto the lower-dimensional axes that actually affect user behavior. The designer's heuristic is: "these three layouts all put the action button above the fold with the data table as primary content — they're the same design in different clothes." This allows decision-makers to choose between genuinely different strategic approaches rather than getting lost in cosmetic preference debates.

### Capability gap
An AI can cluster its own outputs by visual similarity (pixel distance, layout geometry). A non-designer operator can apply explicit criteria ("show me only the ones with the sidebar on the left"). The gap is **knowing which dimensions matter for user behavior** — the designer's clustering isn't based on visual similarity but on *interaction-structural similarity*, which requires understanding how layout differences translate to different user task-flows. Two visually dissimilar layouts might be structurally identical (same content hierarchy, different styling), and two visually similar layouts might be structurally different (same grid, but one makes the chart interactive and the other makes the table interactive). The mapping from visual features to behavioral consequences is the compression function the designer applies.

### Breakage conditions
- AI systems that can self-cluster outputs along interaction-structural dimensions (not just visual similarity) and present only structurally distinct candidates
- Standardized structural taxonomies for common design patterns that a non-designer can apply as filters ("show me one from each information-hierarchy archetype")
- The compression becoming unnecessary because AI generates fewer, more targeted options from better-specified prompts rather than brute-forcing the space

### Attack
The 90% elimination claim sounds impressive but examine the denominator. The combinatorial explosion exists *because the AI generates it* — this is a problem created by the tool, not an intrinsic property of the design task. Before generative AI, a designer produced 3-5 concepts, not 50. You're arguing the designer is valuable for cleaning up a mess that only exists in the AI-heavy workflow. A smarter workflow eliminates the explosion upstream: better prompting, constrained generation within design-system rules, or agentic systems that self-evaluate structural distinctness before presenting options. The structural-clustering capability you describe is already partially present in embedding-based similarity detection; extending it to interaction-structural dimensions is an engineering problem, not a philosophical one. Within 2 years, the generation tool and the compression tool will be the same system. You're also confusing speed with necessity — yes, a designer does this faster *today*, but "faster" is a shrinking advantage against improving AI, while "only a human can" is durable. This lens describes a transitional bottleneck, not a permanent one.

### Verdict
COLLAPSES

### Residual value
Transitional efficiency gain during the 1-3 year window before generation systems internalize structural-distinctness constraints — after which the compression step is absorbed into the generation step.

---

## Lens 4: Structural Process Friction

### Claim
A human designer's value is functioning as a mandatory deliberation pause between idea and code, where bad ideas die of exposure during the design phase, and the measurable output is the reduction in shipped-then-reverted features.

### Mechanism
In organizations without a design phase, the path from "idea in someone's head" to "code in production" has minimal friction. Many ideas that feel compelling in a meeting feel obviously wrong when someone has to specify how they actually work — what the first-time user sees, what happens on the second visit, what the notification says, how the feature degrades on mobile. The designer's function here is not *judgment* (saying "this is a bad idea") but *forced elaboration*: by requiring that an idea be specified at the interaction level before engineering begins, the designer imposes a cost on vagueness. Ideas that can't survive specification — because they have no coherent interaction model, because they require states no one can design, because they contradict existing patterns — die during design rather than after engineering investment. The measurable value is the **revert rate delta**: the difference in shipped-then-reverted features between teams with and without this deliberation gate.

### Capability gap
An AI can generate detailed interaction specifications from a vague feature description. A non-designer operator can prompt for this. The gap is that **the friction is social, not technical**. An AI-generated specification doesn't impose the same organizational cost on vagueness because it's too easy to produce — a PM can generate a plausible-looking spec in 10 minutes and claim the deliberation happened. The designer's value is partly that specification is *expensive* enough to be a real gate: it takes days, it requires meetings, it surfaces conflicts. The human designer is a Schelling point for "we haven't thought this through yet" in a way that a fast AI-generated spec cannot be, because the speed of generation undermines the deliberative function.

### Breakage conditions
- Organizations that replace the designer-as-gate with other structured deliberation mechanisms (design review boards, spec templates with mandatory fields, automated interaction-state coverage checks)
- The social friction becoming net-negative when the org's bottleneck shifts from "shipping bad things" to "shipping too slowly," making the deliberation gate a competitive liability
- Leadership correctly identifying that the deliberation value comes from the *process*, not the *person*, and implementing the process without the headcount

### Attack
This is the most honest lens and also the most damning. You're explicitly arguing that the designer's value is *not their output* but *their existence as an organizational speed bump*. A COO reads this and sees: "we're paying $180K/year for someone whose primary value is that they slow things down, and the slowing-down could be achieved by a mandatory spec template and a 48-hour review period." You've also identified the fatal contradiction yourself — the value depends on the friction being expensive, but every other lens argues designers should use AI to work *faster*. You can't simultaneously be valuable because you're fast at compression (Lens 3) and valuable because you're slow enough to impose deliberation cost (Lens 4). The revert-rate metric is testable, and I'd bet that most organizations would find that a structured spec-review process without a dedicated designer produces comparable revert-rate improvements at a fraction of the cost. This is a process design problem, not a staffing problem.

### Verdict
COLLAPSES

### Residual value
The deliberation function is real but belongs to a process, not a role — any mandatory elaboration gate achieves the same revert-rate reduction without dedicated design headcount.

---

## Lens 5: Learned-Behavior Ledger

### Claim
A human designer's value is maintaining a running model of the existing user base's learned behaviors and pricing the switching cost of proposed changes so that relearning tradeoffs are made explicitly.

### Mechanism
Every shipped interface creates user habits — learned gesture targets, memorized navigation paths, internalized information hierarchies. When a team proposes a change (moving the settings icon, restructuring the navigation, changing the meaning of a color), there is a switching cost imposed on existing users who must unlearn old behavior and learn new behavior. This cost is invisible in most product discussions because it doesn't appear in any dashboard. The designer's operational function is **switching-cost accounting**: maintaining a model of what users have learned (from prior research, support tickets, behavioral data, and personal pattern-matching across the product surface), estimating the relearning burden of proposed changes, and forcing the team to make an explicit tradeoff ("this redesign improves new-user onboarding by X but imposes Y hours of relearning on Z existing users"). Without this function, teams systematically undervalue existing-user fluency because it's an invisible asset on no balance sheet.

### Capability gap
An AI can analyze behavioral data to identify established usage patterns. A non-designer operator can surface metrics on feature adoption and habitual usage. The gap is **cross-surface pattern integration over time** — the designer holds a longitudinal model of how the product's interaction patterns have evolved, which changes users have already absorbed (and at what cost), and which areas of the product are "load-bearing habits" versus lightly-held behaviors. This model is not stored in any single data source; it's assembled from years of research synthesis, support-ticket pattern recognition, and observation of user behavior across releases. The switching-cost estimate requires weighting not just current usage frequency but *depth of learned behavior* — a rarely-used feature with a complex learned workflow has higher switching cost than a frequently-used feature with a simple one.

### Breakage conditions
- AI systems that can ingest longitudinal behavioral data + product changelog + support tickets and auto-generate switching-cost estimates for proposed changes
- Organizations that instrument learned-behavior metrics directly (time-to-proficiency after changes, support ticket spikes correlated with releases, feature-usage recovery curves)
- The model becoming less valuable as products shift toward AI-mediated interfaces where the user's "learned behavior" is a natural-language interaction pattern rather than a spatial/gestural one

### Attack
The "running ledger" metaphor flatters the designer, but let's audit the actual ledger. Ask any designer to produce their switching-cost model for the current product and you'll get a verbal narrative, not a quantified model. The "model" is vibes about what users are used to — which is valuable intuition but not the rigorous accounting this lens claims. A competent data analyst with access to behavioral logs, support tickets, and release-correlated metrics can produce a *more accurate* switching-cost estimate because they'll actually quantify it rather than relying on pattern-matching from memory. The longitudinal knowledge argument is also weakening: as products instrument more behavior and retain more data, the designer's accumulated memory becomes less valuable relative to the queryable data warehouse. You're describing a compensatory function that exists because organizations don't measure switching costs — once they do (and the tooling is nearly there), the designer's intuitive ledger is outperformed by the instrumented one.

### Verdict
SURVIVES WEAKENED

### Residual value
The switching-cost accounting function survives in organizations that lack mature behavioral instrumentation — which is most of them today — but the value ceiling drops as product analytics matures and the intuitive ledger is replaced by measured data.
