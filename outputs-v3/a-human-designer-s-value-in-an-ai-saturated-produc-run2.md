## Lens 1: Exhaustive Interaction-State Specification

## Claim
A human designer's irreducible value is producing specifications complete enough that engineers encounter zero undecided interaction-state questions during implementation.

## Mechanism
Design production (layout, color, typography) is commoditized by AI. What remains is the systematic enumeration of every interaction state a component can occupy: empty, error, loading, overflow, partial-permission, degraded-connectivity, mid-animation, conflicting-input, and edge-case states that arise from combinatorial intersections of feature flags, user roles, and data conditions. This is not aesthetic work — it is a topological inventory of a state machine. The designer holds the product's full state graph in working memory, cross-references it against the current change, and identifies which states are newly created, invalidated, or left ambiguous. The output is a complete decision record, not a visual artifact.

## Capability gap
A non-designer operator working with AI can generate screens for happy-path flows. What they cannot reliably do is enumerate states they haven't experienced or imagined. The state-space grows combinatorially with each permission role, data condition, and concurrent feature. Identifying which intersections are reachable requires a mental model of the product's interaction architecture that accumulates over months of shipping decisions. An AI can enumerate states from a formal spec, but someone must first recognize which dimensions of variation exist — and the gap is precisely that the spec is what's being created, not consumed.

## Breakage conditions
- AI models gain the ability to infer reachable state-spaces directly from codebases and API schemas, generating exhaustive state inventories from implementation rather than from a designer's mental model
- Engineering teams adopt formal state-machine tooling (e.g., XState) that makes unhandled states a compile-time error rather than a design-review discovery
- The cost of shipping an unspecified state drops to near-zero because hot-patching and server-driven UI allow instant post-ship correction, making pre-ship completeness a premature optimization

## Attack
The weakest assumption is that pre-ship specification completeness is economically superior to post-ship detection-and-patch. In a continuous-deployment environment with feature flags and instant rollback, the cost of discovering an unhandled empty state in production may be lower than the cost of a human systematically enumerating it in advance. You're also confusing accumulated product knowledge with the design role specifically — a senior PM or engineer with equal tenure holds the same state-graph intuition. Within 18 months, an AI agent with codebase access will parse route guards, API response schemas, and feature-flag matrices to generate a reachable-state inventory that is more complete than any human's working memory, because it doesn't forget edge cases from two sprints ago.

## Verdict
SURVIVES WEAKENED

## Residual value
The designer's value compresses to the shrinking window where the product's state-space is too implicit to be machine-inferred and too large for engineers to discover by shipping — real today, but structurally temporary.

---

## Lens 2: Post-Ship Interaction-Level Forensic Diagnosis

## Claim
A human designer's irreducible value is producing falsifiable causal accounts of why a shipped feature failed by replaying actual user behavior against the designed interaction path and distinguishing concept failure from execution failure from measurement failure from timing failure.

## Mechanism
When a feature underperforms, the default organizational response is to examine aggregate metrics (conversion rate dropped 4%) and generate hypotheses informally. A designer performing forensic diagnosis does something structurally different: they reconstruct the intended interaction sequence, overlay actual session-replay behavior, and identify the precise divergence point — where users departed from the designed path. They then classify the failure mode: (a) users understood the concept but couldn't execute the interaction (execution failure — fix the UI), (b) users executed correctly but the concept didn't match their goal (concept failure — rethink the feature), (c) the feature worked but the metric doesn't capture it (measurement failure — fix the instrumentation), or (d) the feature works but was released into a context that suppresses its value (timing failure — relaunch). This classification is operationally distinct because each failure mode demands a different and mutually exclusive remediation.

## Capability gap
An AI can surface behavioral patterns in session data and flag anomalies. A competent PM can read dashboards. Neither reliably produces the counterfactual reasoning required: "given the designed intent, which causal chain best explains the observed behavior?" This requires simultaneously holding the designed model (what was supposed to happen), the observed model (what did happen), and the organizational model (what was measured and why) — then generating competing explanations and identifying which ones are testable. The gap is not data access but the structured abductive reasoning applied across three different frames of reference that live in different systems and different people's heads.

## Breakage conditions
- AI agents gain access to design specs, session replay, analytics dashboards, and feature-flag context simultaneously, enabling automated divergence-point detection between intended and actual user paths
- Organizations adopt standardized failure taxonomies (concept/execution/measurement/timing) as part of post-launch review templates, making the classification a checklist anyone can follow rather than a skilled inference
- The iteration cycle becomes fast enough that diagnosis is replaced by A/B experimentation — instead of figuring out why V1 failed, you ship V2/V3/V4 in parallel and let the data pick the winner

## Attack
This is the most self-serving lens of the five. You've described a consulting engagement, not an ongoing role. Forensic diagnosis happens episodically — maybe 2-4 times per quarter for features significant enough to warrant it. That's a fractional-time function, not a headcount. More critically, you're assuming organizational willingness to do root-cause analysis at all; most product teams don't pause to diagnose, they pivot. And the "three frames of reference" argument collapses the moment an AI agent can ingest the design file, the session replay, and the analytics dashboard in a single context window — which is an integration problem, not an intelligence problem. Within two years, an agent that can read Figma, Amplitude, and FullStory simultaneously will generate candidate failure-mode classifications faster than a human, and the PM will pick the most plausible one. You're pricing a skill at full-time headcount that the market needs for 20 hours a quarter.

## Verdict
SURVIVES WEAKENED

## Residual value
The diagnostic framework itself is durable and genuinely under-practiced, but it justifies a capability, not a permanent seat — it survives as a competency embedded in senior ICs or fractional specialists, not as a team-size argument.

---

## Lens 3: Compressing Combinatorial Option Explosion

## Claim
A human designer's irreducible value is collapsing a combinatorial explosion of AI-generated design options by rapidly classifying which candidates are structurally distinct versus superficially varied, so decision-makers evaluate genuinely different approaches rather than cosmetic permutations.

## Mechanism
When an AI generates 50 layout candidates for a dashboard, a non-designer sees 50 options. A designer performing structural compression identifies that 50 candidates occupy perhaps 4 distinct information architectures — the remaining 46 are typographic, chromatic, or spacing variations on those 4 structures. The operation is not quality evaluation ("which is best?") but equivalence-class identification ("which are actually the same decision?"). This is pattern-matching against a latent taxonomy of interaction structures: card grid vs. data table vs. timeline vs. spatial canvas are structurally distinct; the same card grid with different border radii is not. The designer reduces the decision space by an order of magnitude before anyone evaluates quality, preventing the pathology where teams spend hours debating options that are architecturally identical.

## Capability gap
A non-designer operator cannot reliably distinguish structural variation from cosmetic variation because they lack the internalized taxonomy of interaction patterns. They tend to over-weight visual differences (different colors feel like different designs) and under-weight structural ones (a fundamentally different navigation model rendered in similar colors feels like the same design). An AI could in principle cluster its own outputs by structural similarity, but current models lack a reliable self-metric for "structural distinctness" as perceived by users — they cluster by pixel similarity or embedding distance, neither of which maps to the interaction-architecture equivalence classes that determine whether users will behave differently.

## Breakage conditions
- AI models develop reliable self-clustering by interaction-structure equivalence — e.g., generating outputs tagged with their own structural archetype, so the compression step is automated at generation time
- The generation step itself becomes constrained enough (through better prompting or structured generation) that the combinatorial explosion never occurs — you ask for "4 structurally distinct approaches" and get them without needing post-hoc filtering
- Organizations adopt structured decision frameworks (e.g., explicitly naming the architectural dimension being explored) that make the structural/cosmetic distinction legible to non-designers

## Attack
The weakest assumption is that the combinatorial explosion is a durable problem rather than a temporary artifact of early-generation AI tooling. Current models over-generate because they lack constraint; the fix is better prompting and structured generation, not a human filter. Within 18 months, a designer-operator will prompt "generate 4 structurally distinct dashboard architectures, each with 3 cosmetic variants" and the model will comply, because structural distinctness is a learnable classification, not an ineffable human perception. You've identified a real bottleneck in 2024-era workflows and incorrectly projected it as permanent. The role you're describing is "AI output curator," and curation roles collapse as generation quality improves — exactly as photo editors became unnecessary when cameras got good enough. Also: the 90% elimination claim is unfalsifiable. If you can't operationally define "structurally distinct," you can't measure whether the human is actually performing the compression or just exercising preference bias and calling it expertise.

## Verdict
COLLAPSES

## Residual value
The underlying skill (structural pattern taxonomy) retains value as an input to prompt engineering and AI-tooling configuration, but the curation-as-ongoing-role framing does not survive improved generation constraints.

---

## Lens 4: Structural Process Friction

## Claim
A human designer's irreducible value is functioning as a mandatory deliberation pause between ideation and implementation, where the measurable output is the rate of features that would have been shipped then immediately reverted.

## Mechanism
In a high-velocity engineering organization, the constraint on shipping is not production capacity but decision quality. A designer in the workflow creates a structural delay — not because their review takes time, but because their presence forces the team to externalize the interaction model before writing code. This externalization is the actual mechanism: articulating "here is what the user will see and do" in a reviewable artifact exposes logical gaps, conflicting assumptions, and unstated dependencies that survive in verbal or text-only planning. The designer's judgment may or may not be good; the forcing function is valuable regardless. The measurable output is the revert rate: features that passed through the design gate versus features that bypassed it, compared on time-to-revert and rework cost.

## Capability gap
This is not a capability gap in the traditional sense — it's a process-architecture argument. A non-designer + AI can produce the same artifact (interaction spec, prototype). What they cannot replicate is the organizational commitment to pause. Without a named role whose job is to produce this artifact, the step gets skipped under deadline pressure. The designer's value is partly positional: they are the person whose calendar must be cleared before the feature moves forward. An AI has no calendar and no organizational standing to block a sprint.

## Breakage conditions
- Organizations implement mandatory AI-generated interaction reviews as a CI/CD gate, replacing the human checkpoint with an automated one that is harder to skip than a human is to overrule
- The revert-rate data shows no statistically significant difference between designer-gated and non-designer-gated features, removing the empirical foundation
- Engineering velocity becomes so high and revert cost so low (feature flags, instant rollback, server-driven UI) that the prevention-is-cheaper-than-cure assumption no longer holds

## Attack
This is the most honest lens and simultaneously the most damning. You've admitted the designer's judgment isn't the value — the *delay* is the value. That's an argument for a process gate, not a headcount. A mandatory "interaction-spec review" stage in your project management tool, populated by an AI-generated draft and reviewed by the PM and tech lead, achieves the same forcing function at zero marginal headcount cost. You've also made the value entirely contingent on organizational dysfunction — the argument is "without a designer, teams skip important steps." That's an argument for better process discipline, not for a specific role. A cost-focused COO reads this and hears: "Designers are expensive calendar blockers. I can replace them with a Jira workflow stage and save $150K/year per head." And they're not wrong. The revert-rate metric is the only thing that could save this, and most organizations don't track it with enough rigor to make the case.

## Verdict
COLLAPSES

## Residual value
The insight that deliberation pauses reduce revert rates is operationally valuable, but it justifies a process step, not a role — any mandatory review gate achieves the same effect.

---

## Lens 5: User-Behavior Switching-Cost Ledger

## Claim
A human designer's irreducible value is maintaining a running model of the existing user base's learned interaction behaviors and pricing the switching cost of proposed changes so the team makes relearning tradeoffs explicitly rather than treating each release as if users have no prior state.

## Mechanism
Every shipped interface teaches users a set of behaviors: where to tap, what gestures work, what hierarchy the information follows, what feedback to expect. These learned behaviors constitute an invisible liability — any change that violates them imposes a relearning cost on users, which manifests as support tickets, churn, or silent abandonment. A designer maintaining this ledger performs a specific operation: for each proposed change, they identify which existing learned behaviors it disrupts, estimate the population of affected users (power users vs. new users have different learned states), and price the disruption against the benefit. The output is not "don't change it" but "here is what this change costs in relearning, and here is who pays." This converts an implicit tradeoff into an explicit one.

## Capability gap
An AI can analyze behavioral telemetry and identify usage patterns. A PM can read the data. What neither reliably does is maintain the longitudinal, cross-feature model of what users have *learned* as opposed to what they *do*. Current behavior is observable; learned expectations are inferential. A user who navigates to Settings via the hamburger menu does so because they learned it three years ago — the telemetry shows the click, not the expectation. When you move Settings, the AI sees the click disappear; the designer predicted it would disappear and priced the cost before shipping. The gap is predictive modeling of expectation violation, which requires holding the full history of what the product taught users to do, not just what users currently do.

## Breakage conditions
- AI models gain access to the full product changelog cross-referenced with behavioral telemetry, enabling automated identification of learned-behavior disruption before changes ship
- User bases become accustomed to frequent interface changes (as with social media platforms), reducing switching costs to near-zero and making the ledger economically irrelevant
- The product moves to an AI-driven adaptive interface where each user sees a personalized UI, eliminating the concept of a single learned-behavior model that applies to a population

## Attack
The weakest assumption is that learned-behavior modeling requires a dedicated human maintaining a mental ledger rather than an institutional artifact. A well-maintained design system with documented interaction patterns, combined with telemetry showing feature-usage frequency and user tenure segmentation, gives any competent operator the same inputs. You're describing a database, not a skill. Within two years, an AI agent with access to your design system changelog, your analytics, and your support ticket history will generate a "switching cost impact report" for any proposed change that is more comprehensive than any single human's memory — because it doesn't forget that you changed the export button location 14 months ago and 30% of users still navigate to the old location. The "longitudinal model" argument is actually an argument *against* human memory and *for* machine memory. You've described the value, then accidentally proved the machine does it better.

## Verdict
SURVIVES WEAKENED

## Residual value
The switching-cost framing is a genuinely underleveraged analytical tool, but the human advantage is transitional — it persists only until the product's interaction history is machine-readable, at which point the ledger function migrates to tooling and the designer's role reduces to interpreting its output.
