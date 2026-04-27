## Lens 1: Edge-State Specification Completeness

## Claim
A human designer's irreducible value is producing interaction-state inventories exhaustive enough that engineers encounter zero undecided questions during implementation.

## Mechanism
The designer systematically enumerates every combination of system state (empty, loading, error, overflow, partial-permission, offline, degraded) crossed with every user state (first-visit, returning, mid-flow-interrupted, permissioned-differently) for each surface. This inventory is produced before engineering begins, meaning decisions are made when changing them is cheap (design time) rather than expensive (implementation time). The output is a decision matrix, not pixels — it forces resolution of ambiguity that would otherwise surface as engineer judgment calls, Slack threads, or silent defaults that create inconsistency.

## Capability gap
The gap is not enumeration itself — a checklist can prompt for states — but the judgment of which state combinations are *reachable in production* given the specific system architecture, data model, and user journey graph. A non-designer with a template will over-enumerate (wasting review time on impossible states) or under-enumerate (missing states that require system knowledge to anticipate). The designer holds a working model of the product's state space that makes enumeration tractable.

## Breakage conditions
- AI can ingest the codebase, API contracts, and analytics to infer reachable states directly, making the human's mental model redundant
- Engineering teams adopt typed state machines (e.g., XState) where the compiler itself forces exhaustive handling, eliminating the upstream specification need
- The cost of fixing an undecided state post-ship drops near zero (feature flags, instant rollback, server-driven UI) making upfront completeness less valuable than rapid patching

## Attack
This confuses ROLE with OUTPUT. The output is "a complete state inventory" — that's a bounded, enumerable artifact. Within 18 months, an AI agent ingesting component trees, API schemas, and error taxonomies will generate state matrices with higher coverage than any human, because it won't suffer attention fatigue on the 47th permutation. The human's "working model of the product" is just cached context — exactly what LLMs with full codebase access already do better. You're paying a $180k salary for someone to be a lossy, slow index of your own system.

## Verdict
COLLAPSES

## Residual value
Temporary bridging value where teams lack typed state management and AI tooling hasn't been integrated into the design-to-eng handoff — a gap that shrinks quarterly.

---

## Lens 2: Post-Ship Forensic Diagnosis

## Claim
A human designer's irreducible value is producing falsifiable causal accounts of why a shipped feature failed by replaying actual user behavior against the designed intent and distinguishing concept failure from execution failure from measurement failure from timing failure.

## Mechanism
After a feature underperforms, the designer reconstructs the intended interaction path, overlays session recordings and funnel data, and identifies where user behavior diverged from the designed path. They then construct competing hypotheses — was the concept wrong (users don't want this), the execution wrong (users want it but can't find/use it), the measurement wrong (users succeeded but we're tracking the wrong signal), or the timing wrong (users weren't ready yet)? The designer's value is producing a *structured differential diagnosis* that prevents the team from defaulting to "ship more stuff" or "A/B test everything" as a response to ambiguity.

## Capability gap
This requires simultaneously holding the *intended* design rationale (why decisions were made), the *observed* behavioral patterns (what actually happened), and domain knowledge of what constitutes meaningful behavioral deviation versus noise. A non-designer defaults to metric-first reasoning ("conversion dropped, so it failed") without interrogating whether the metric was the right proxy. The designer operates as a translator between quantitative signal and qualitative intent.

## Breakage conditions
- AI agents capable of ingesting session replay data, design rationale documents, and metrics simultaneously and generating structured causal hypotheses
- Teams adopt pre-registration of success criteria and automated anomaly detection that makes post-hoc narrative construction unnecessary
- The forensic diagnosis is only valuable if the team *acts differently* based on it — if most feature failures lead to "try again differently" regardless of cause, the diagnosis is intellectual overhead

## Attack
This is the most self-serving framing possible: "only I can explain why things failed, and my explanation is unfalsifiable in the short term." A competent product analyst with session replay tools already does this. The designer's supposed advantage — holding "design rationale" — is just institutional memory, which is stored in documents, Figma annotations, and commit messages. Within two years, an AI agent will ingest the full decision history, replay sessions, cross-reference with funnel data, and generate the same structured diagnosis in minutes. The real question: how often does this forensic work actually change a team's next action versus confirming the PM's existing narrative? If the answer is "rarely," you've described an expensive postmortem ritual, not a decision-altering function.

## Verdict
SURVIVES WEAKENED

## Residual value
The human retains value not in the analysis itself but in the organizational credibility to make the diagnosis *politically actionable* — telling a PM their concept was wrong requires standing that an AI report or junior analyst doesn't carry. This is influence, not design.

---

## Lens 3: Compression of Combinatorial Option Space

## Claim
A human designer's irreducible value is collapsing a large set of AI-generated design candidates into a small set of *structurally distinct* options by identifying which variations are cosmetically different versus architecturally different, so decision-makers choose among genuine alternatives.

## Mechanism
When AI generates 50 layout candidates, a human designer rapidly classifies them by underlying information architecture (what's prioritized, what's hidden, what's grouped) rather than surface treatment (color, spacing, type). This classification uses pattern-matching against known structural archetypes — the designer recognizes that 40 of 50 options are the same IA with different paint, leaving perhaps 4 genuinely different approaches. The designer's output is a curated shortlist with annotations explaining *what decision each option represents* (e.g., "this one prioritizes discovery over task completion"). Without this compression, decision-makers either evaluate all 50 (paralysis) or pick based on surface preference (cosmetic optimization masquerading as strategy).

## Capability gap
The gap is defining what "structurally distinct" means in context. Two layouts may look different but serve the same user journey identically; two similar-looking layouts may encode fundamentally different assumptions about user intent. This judgment requires a taxonomy of *what matters* that's product-specific and not fully articulable as a rule set — it's closer to a learned classification model trained on years of seeing which "different-looking" designs produced identical outcomes.

## Breakage conditions
- AI develops reliable self-clustering of its own outputs by functional/structural similarity, reducing the human to a final pick from pre-clustered groups
- Teams define explicit evaluation criteria upfront (e.g., "optimize for task completion time for returning users"), making structural distinctness measurable rather than judgment-dependent
- The volume of AI-generated options drops because AI gets good enough that the first output is usually right, eliminating the combinatorial explosion entirely

## Attack
You're describing a curator, not a designer. Curation of AI outputs is a skill, but it's a *cheaper* skill than full-stack design — it requires pattern recognition without production ability. A product manager with 6 months of training can learn to cluster options by information architecture. More importantly, this role has a built-in expiration date: as generative models improve, they'll either produce fewer, better options (eliminating the explosion) or self-annotate structural dimensions (eliminating the human classifier). You've identified a real transitional bottleneck, but you've confused a 2-year workflow friction with a durable human advantage.

## Verdict
COLLAPSES

## Residual value
A 12–24 month transitional role that becomes a minor competency within product management rather than a standalone function.

---

## Lens 4: Structural Process Friction

## Claim
A human designer's irreducible value is imposing a mandatory deliberation pause between ideation and implementation — not through their judgment quality but through the temporal delay their involvement creates — measurably reducing the rate of features that would be shipped then immediately reverted.

## Mechanism
The designer's calendar, review process, and deliverable expectations create a 2–10 day gap between "PM has idea" and "engineer writes code." During this gap, enthusiasm decays, edge cases surface in conversation, stakeholders raise objections, and roughly 20–40% of features quietly die without ever consuming engineering resources. The designer doesn't kill these features through superior judgment — the *process* kills them by creating a window in which natural attrition operates. The measurable output is the revert rate and the ratio of features-ideated to features-shipped, compared against teams with no design gate.

## Capability gap
An AI can produce design artifacts in hours, not days. A non-designer operator with AI tools eliminates the temporal gap entirely. The human designer's value here is specifically their *slowness* and the organizational norm that "design must review" — without the human, there's no legitimate reason to pause. No other role carries the cultural permission to say "wait, let me think about this" without being seen as blocking.

## Breakage conditions
- Organizations adopt explicit "cooling-off" policies (mandatory 48-hour holds, pre-mortems, staged rollouts) that provide the same friction without a human designer
- The cost of shipping-then-reverting drops below the cost of pre-ship deliberation (instant rollback, feature flags, 1% canaries make reversion cheap)
- Leadership decides speed-to-market matters more than revert avoidance, explicitly choosing to pay the revert tax for faster iteration

## Attack
This is extraordinary. You've defined the designer's value as *being slow* — as organizational sand in the gears. Any COO who reads this would immediately ask: "So if I institute a 3-day mandatory hold before any feature enters sprint, I can eliminate the design team and get the same benefit for free?" The answer is yes. You've also ignored that the same friction blocks *good* ideas alongside bad ones — the 20–40% attrition rate isn't selective, it's random. Worse, you've admitted the mechanism isn't the designer's judgment but their *presence as a process node*. That's a scheduling artifact, not a human capability. I can replicate this with a Jira workflow rule and save $600k/year in headcount.

## Verdict
COLLAPSES

## Residual value
Nothing — the function described is purely procedural and trivially replaceable by process policy.

---

## Lens 5: Switching-Cost Ledger for Learned Behaviors

## Claim
A human designer's irreducible value is maintaining a continuously-updated model of what the existing user base has already learned — specific gesture targets, navigation paths, information hierarchy expectations — and pricing the cognitive switching cost of proposed changes so the team makes relearning tradeoffs explicitly.

## Mechanism
The designer maintains an implicit (and partially explicit) map of user-learned behaviors: "users expect the primary action in the top-right," "the swipe-to-archive gesture is now muscle memory for 60% of daily actives," "power users navigate via keyboard shortcuts that bypass the visible UI." When a proposed change alters any of these learned patterns, the designer quantifies the switching cost — not in abstract terms but as specific predictions: "this change will break the workflow of X% of users who have learned Y, requiring Z sessions to relearn." This pricing function forces the team to treat UX debt like technical debt: visible, quantified, and traded off against feature value rather than silently imposed.

## Capability gap
The gap is that this ledger exists primarily as tacit knowledge built from years of watching the *same* user base interact with the *same* product. It's not derivable from analytics alone (analytics show what users do, not what they've *learned to expect*). It's not derivable from usability testing (new test participants haven't built the learned behaviors). It requires longitudinal familiarity with the product's interaction history — which gestures were introduced when, which were reinforced by frequency, which are fragile because they were learned recently. An AI can process usage data but cannot yet distinguish "users do X because it's optimal" from "users do X because they learned it 3 years ago and would prefer Y if the switching cost were zero."

## Breakage conditions
- Instrumentation advances to track not just behavior but *behavioral rigidity* — e.g., measuring how quickly users adapt when A/B tests change interaction patterns, directly quantifying switching cost without human interpretation
- The product shifts to a model where AI-personalized interfaces make "the user base" less monolithic — if every user has a slightly different UI, there's no single ledger to maintain
- Gradual migration strategies (parallel paths, progressive disclosure of changes) become standard, making switching cost manageable without upfront pricing

## Attack
The "tacit knowledge" claim is the weakest link. You're arguing that the designer carries irreplaceable context about user expectations that can't be externalized. But this is exactly what behavioral cohort analysis, feature-adoption curves, and interaction telemetry already approximate. Within 2 years, an AI agent with access to 3 years of session data, feature release history, and A/B test results will construct a more accurate, more comprehensive model of learned behaviors than any single human — because it won't suffer recency bias, won't over-index on vocal users, and won't forget the gesture change from 18 months ago. The "switching cost pricing" function is valuable, but it's a *calculation* based on data, not an irreducible human insight. You've described a knowledge management problem and confused it with a human capability problem.

## Verdict
SURVIVES WEAKENED

## Residual value
The human retains transitional value as the interpreter who translates switching-cost data into *organizational language that triggers action* — because a dashboard showing "43% behavioral rigidity score" doesn't stop a PM from shipping, but a designer in the room saying "you're about to break the core workflow of half your DAUs" sometimes does.
