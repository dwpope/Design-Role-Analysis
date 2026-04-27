## Lens 1: Exhaustive State Specification

### Claim
A human designer's irreducible value is maintaining the combinatorial awareness needed to enumerate every interaction state a component can enter — because the cost of a missed state is an engineer making a UX decision by default, and those defaults compound into incoherent products.

### Mechanism
A product surface with N interactive elements has a state space that grows combinatorially across permissions, data availability, error conditions, and temporal sequences. The designer's actual work is traversing this space systematically: for each component, asking "what happens when the data is absent, partial, stale, forbidden, or in conflict with another component's state?" This traversal requires holding a mental model of both the system's data dependencies and the user's sequential experience simultaneously. The output is not a pixel-perfect mockup but a decision table — every cell filled, no "TBD." The mechanism is disciplined enumeration under a constraint that the engineer's implementation must be decision-complete at code time, not at QA time.

### Capability gap
An AI can generate plausible states when prompted ("show me the empty state for this table"), but it cannot self-initiate the *question* of which states exist without a complete system model it doesn't have. A non-designer operator doesn't know which states to ask about because they lack the pattern library of "ways UIs break" accumulated across multiple shipped products. The gap is not generation — it's the unprompted identification of states that need to exist, particularly cross-component dependencies (e.g., "what does the dashboard show when the user has permission to see aggregate data but not individual records, and one of the three data sources is rate-limited?").

### Breakage conditions
- AI agents gain persistent project context and can autonomously crawl a component tree against a data model to enumerate reachable states without human prompting
- The organisation adopts a design system rigid enough that edge-case handling is encoded in component-level defaults, making per-feature enumeration unnecessary
- Engineers become the specifiers themselves using AI-assisted prototyping tools that let them explore states faster than waiting for a designer's handoff document

### Attack
The load-bearing assumption is that state enumeration requires a *dedicated human role* rather than a *checklist process*. A competent PM or engineer with a "state audit template" (empty, error, loading, partial-permission, overflow, offline, concurrent-edit) and an AI that generates the visual output for each cell can replicate 85% of this value at 20% of the cost. The remaining 15% — novel cross-component dependencies — is real but doesn't justify a full-time headcount; it justifies a review gate. You're confusing the output (a complete spec) with the role (a designer); the output is achievable through process discipline applied by anyone. This is also self-serving reasoning: designers love to believe they're the only ones who "think in states," but that's a trainable skill, not an innate property of the role.

### Verdict
SURVIVES WEAKENED

### Residual value
The value compresses from "produce the specifications" to "audit specifications produced by AI + operators for non-obvious state gaps," which is a fractional-time review function, not a full-time production role.

---

## Lens 2: Post-Ship Forensic Diagnosis

### Claim
A human designer's irreducible value is performing causal decomposition on feature failures — separating concept failure from execution failure from measurement failure from timing failure — because without this diagnosis, teams repeat the same class of mistake under different surface features.

### Mechanism
When a shipped feature underperforms, the default organisational response is to examine aggregate metrics (conversion dropped, engagement flat) and either iterate on the surface or kill the feature. The designer's actual work is reconstructing the *intended interaction path* against *observed behavior sequences* (session recordings, funnel data, event logs) and identifying where divergence occurs. They then produce a falsifiable causal account: "Users understood the concept but couldn't find the entry point" (execution failure) vs. "Users found the entry point but the concept didn't match their mental model" (concept failure). The mechanism is structured abductive reasoning constrained by both the design intent (which only the designer holds fully) and behavioral evidence. This diagnosis determines whether the next iteration should change the layout, the concept, the targeting, or nothing.

### Capability gap
AI can surface behavioral patterns in session data ("40% of users dropped off at step 3"), but it cannot distinguish between competing causal explanations without access to the *intended* experience model — the theory of why each step exists and what user cognition it assumes. A non-designer operator sees the same data but defaults to the most salient explanation (usually "the button was hard to find") rather than systematically testing alternatives. The gap is holding the design rationale as a falsifiable model and running it against behavioral data to locate the *class* of failure.

### Breakage conditions
- Design rationale is captured in structured documentation (decision logs, assumption registers) that AI can parse and compare against behavioral data autonomously
- Session-replay AI advances to the point where it can generate causal hypotheses from behavior patterns and rank them by explanatory power without human framing
- The organisation moves to rapid A/B deployment where the cost of testing multiple hypotheses simultaneously is lower than the cost of diagnosing which one is correct

### Attack
The weakest assumption is that design rationale lives exclusively in the designer's head. If you mandate structured decision documentation — "this screen exists because we assume users will X before Y" — then the forensic comparison becomes mechanical: compare assumption log against funnel data. An AI agent with access to both can generate the same causal decomposition. Moreover, most product teams don't *do* this forensic work today even with designers on staff — it's an idealised description of a practice that barely exists. You're defending a role based on work it *could* do, not work it *does* do. And the "rapid A/B" point is fatal: if deploying three alternative fixes costs less than correctly diagnosing which one to deploy, the diagnostic function has negative ROI.

### Verdict
COLLAPSES

### Residual value
The underlying skill (structured causal reasoning about user behavior) is real but is neither unique to designers nor dependent on the role; it survives as an analytical method any operator can apply with AI assistance, not as a role justification.

---

## Lens 3: Option-Space Compression

### Claim
A human designer's irreducible value is collapsing a large set of AI-generated design candidates into a small set of *structurally distinct* options by recognising which variations are cosmetic and which represent genuinely different interaction architectures, so decision-makers evaluate real alternatives rather than the illusion of choice.

### Mechanism
When AI generates 50 layout variations for a feature, most differ only in surface properties (spacing, colour, type hierarchy) while sharing identical information architecture, interaction flow, and state handling. The designer's actual work is classification: grouping candidates by structural properties (navigation model, disclosure pattern, data density, progressive vs. immediate presentation) and selecting one representative from each structural class. This requires parsing visual output into abstract interaction patterns — a form of rapid perceptual chunking that compresses the evaluation space from O(n) to O(k) where k is the number of genuinely distinct approaches. The output is a curated shortlist where every option represents a meaningfully different bet about user behavior.

### Capability gap
AI can generate diversity along axes it's told to vary, but it cannot self-assess whether two outputs are structurally equivalent without an explicit structural taxonomy. A non-designer operator evaluates candidates on surface appeal ("I like this one better") rather than structural differentiation ("these three all use progressive disclosure; we only need one representative"). The gap is the perceptual-analytical skill of seeing *through* visual surfaces to interaction skeletons — recognising that a card layout and a list layout are structurally identical if they present the same information in the same order with the same interaction affordances.

### Breakage conditions
- AI develops reliable self-assessment of structural similarity (e.g., by encoding outputs as interaction graphs and computing isomorphism), making human classification redundant
- Organisations adopt structured generation constraints ("generate one option using tabs, one using progressive disclosure, one using search-first") that force structural diversity at generation time
- The cost of evaluating all 50 options (via automated usability testing or rapid user feedback) drops below the cost of hiring someone to curate them

### Attack
This is the most fragile lens. You're describing a transitional inefficiency in AI generation, not a permanent human advantage. The reason AI produces structurally redundant options is that current tools lack structural awareness — they operate at the pixel level, not the interaction-pattern level. This is a *solvable engineering problem*, not a fundamental capability boundary. Within 18 months, generation tools will accept constraints like "vary the navigation model, hold the data density constant" and produce structurally diverse output by construction. The human curator becomes unnecessary not because AI gets smarter in general, but because this specific bottleneck gets engineered away. You're also dramatically overstating how many organisations actually face a "too many AI options" problem — most are struggling to get *one* good option, not to sort through fifty.

### Verdict
COLLAPSES

### Residual value
Nothing — this is a temporary arbitrage on current AI limitations that will be eliminated by better generation tools, not a durable human capability.

---

## Lens 4: Structural Process Friction

### Claim
A human designer's irreducible value is not their judgment but their *existence as a mandatory process gate* between ideation and implementation — a deliberation pause during which poorly-considered features die from scrutiny exposure, where the measurable output is the reduction in features shipped then immediately reverted.

### Mechanism
In organisations without a design gate, the path from "idea in Slack" to "PR merged" can be hours. Many ideas that feel urgent at conception reveal obvious problems when someone external to the originator is forced to specify them in detail. The designer's actual work here is not design — it's being a structurally mandated interlocutor who asks "what happens when..." questions that the originator skipped. The value is the *cooling-off period* and *forced articulation* their involvement creates, not the quality of their specific answers. The mechanism is organisational: inserting a handoff boundary that requires the idea to survive translation into a different representation (visual spec), which exposes gaps the verbal description concealed. The measurable proxy is the revert rate and the rate of "we should have thought of that" bugs in the first week post-ship.

### Capability gap
AI cannot serve as process friction because it has no organisational standing to block or slow a decision — it answers when asked and doesn't impose temporal delay. A non-designer operator asked to "review this before we build it" can technically serve the same function, but organisations don't grant that blocking authority to someone without a legible role title. The gap is not cognitive but *institutional*: the designer's job title is what gives the gate its stopping power. Without a named role that "owns" the pre-implementation review, the review doesn't happen because no one's job depends on it happening.

### Breakage conditions
- The organisation institutes a mandatory AI-powered pre-implementation review (a "spec linter" that flags unspecified states, missing error handling, and accessibility gaps) as a CI-style gate, replacing the human gate with an automated one
- Engineering teams adopt a practice of self-review using AI pair-programming tools that force state enumeration during implementation, making the pre-build gate redundant
- Leadership decides the cost of occasional reverts is lower than the cost of a permanent deliberation gate (i.e., speed > correctness for their market)

### Attack
This is the most honest lens — and the most damning. You've conceded that the value isn't the designer's *skill* but their *institutional position*. That's not a capability argument; it's a bureaucratic one. Any mandatory review gate produces the same cooling-off effect: a tech lead review, a PM sign-off, an automated spec checker. The moment you admit the value is "someone asks questions before we build," you've made the role fungible with any skeptical interlocutor — including an AI agent configured to challenge assumptions and flag unspecified states. Worse, the human gate is *slower and less consistent* than an automated one: designers have bad days, skip reviews under deadline pressure, and develop blind spots for products they've worked on too long. An AI gate runs every time, checks every state, and doesn't get tired on Fridays. You've accidentally argued for replacing the designer with a linter.

### Verdict
COLLAPSES

### Residual value
The insight that deliberation gates reduce revert rates is valid organisational design — but it argues for *a gate*, not for *a designer*; the function is more reliably served by automated review tooling.

---

## Lens 5: User-State Ledger Maintenance

### Claim
A human designer's irreducible value is maintaining an accurate model of the existing user base's learned behaviors — spatial memory for navigation targets, gestural expectations, information-hierarchy assumptions — and pricing the cognitive switching cost that any proposed change imposes, so the team makes relearning tradeoffs explicitly rather than treating users as stateless.

### Mechanism
Every shipped interface teaches users a set of behaviors: where to look for notifications, what a swipe does, which information appears above the fold. These learned behaviors constitute an invisible "API contract" with the user base. The designer's actual work is maintaining a ledger of these contracts — not formally documented, but held as a working model updated with each release — and computing the switching cost when a proposed change violates one. "Moving the settings icon from the top-right to a hamburger menu saves screen real estate but breaks the spatial memory of 200K daily active users who reach for top-right without thinking." The mechanism is *change-impact pricing*: attaching a cognitive cost estimate to interface modifications so the team can weigh the benefit of the change against the relearning burden. The output is not "don't change it" but "this change costs X in relearning; here's how to amortise it through progressive migration."

### Capability gap
AI has no persistent model of what a *specific* user base has learned from a *specific* product's history of shipped interfaces. It can state general principles ("users expect settings in top-right") but cannot distinguish between a convention the *specific* user base has been trained on for three years vs. one introduced last quarter that hasn't solidified. A non-designer operator doesn't track the accumulation of interface conventions across releases — they see the current state, not the behavioral debt embedded in the user base's muscle memory. The gap is longitudinal product-specific knowledge combined with a framework for pricing the cost of violating it.

### Breakage conditions
- The organisation instruments interaction patterns (heatmaps, click targets, navigation paths) comprehensively enough that an AI can reconstruct the learned-behavior ledger from telemetry data rather than human memory
- Interface changes are deployed as gradual rollouts with automated behavioral-impact measurement, making the "price" empirically observable rather than requiring human estimation
- The product is young enough or changes frequently enough that users have no deeply-learned behaviors to protect (i.e., the switching cost is always low)

### Attack
The weakest assumption is that this ledger must live in a human head. With modern analytics — heatmaps, session recordings, navigation flow analysis — the learned-behavior model is *already empirically observable*. You don't need a designer to "remember" that users reach for the top-right; you need a dashboard that shows 73% of sessions include a top-right click within 2 seconds of page load. An AI agent with access to this telemetry can price switching costs more accurately than a human relying on memory, because the AI computes from data while the human estimates from vibes. The designer's "longitudinal knowledge" advantage also degrades with team turnover — the ledger walks out the door when the designer leaves. A telemetry-based system doesn't quit. That said, you've identified a real *function* that most teams neglect entirely, so there's something here — but it's an analytics capability, not a design role.

### Verdict
SURVIVES WEAKENED

### Residual value
The function of pricing switching costs against learned behavior is genuinely underperformed in most organisations, but survives as an analytical practice (combining telemetry with change-impact assessment) that a designer can champion but does not need to personally embody — residual value is in *establishing* this practice, not in being the ongoing practitioner.

---

## Summary Table

| # | Lens | Verdict | Residual |
|---|------|---------|----------|
| 1 | Exhaustive state specification | SURVIVES WEAKENED | Compresses to audit/review function |
| 2 | Post-ship forensic diagnosis | COLLAPSES | Method survives, role doesn't |
| 3 | Option-space compression | COLLAPSES | Temporary AI limitation, not human advantage |
| 4 | Structural process friction | COLLAPSES | Argues for a gate, not a designer |
| 5 | User-state ledger maintenance | SURVIVES WEAKENED | Establishes practice, doesn't need to be practitioner |
