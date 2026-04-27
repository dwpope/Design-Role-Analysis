## Lens 1: Exhaustive Interaction-State Specification

### Claim
A human designer's irreducible value is producing specifications complete enough that engineers encounter zero undecided interaction-state questions during implementation — the exhaustive inventory of empty, error, loading, overflow, partial-permission, and edge-case states that no one else will systematically enumerate.

### Mechanism
The designer maintains a mental model of the product as a state machine and systematically walks every transition edge, asking "what does the user see here?" for each. This is not visual design — it is combinatorial enumeration of (feature state × permission level × data condition × device class × prior user action). The output is a decision log: for each unspecified state, a binding choice is made and recorded before engineering begins. Without this, engineers either make ad-hoc UI decisions (inconsistently) or block until someone decides, creating schedule drag. The designer's training makes this enumeration habitual rather than effortful — they pattern-match against known state categories rather than deriving each from first principles.

### Capability gap
A competent non-designer guided by AI can enumerate *known* state categories from a checklist. What they lack is the learned instinct for which state combinations are *practically reachable by real users* versus theoretically possible but ignorable. A designer who has shipped products has calibrated priors about which edge cases actually bite — partial data loads on slow connections, permission revocations mid-session, browser back-button during async operations — and prioritizes specification effort accordingly. Without this calibration, you either under-specify (and engineers fill gaps inconsistently) or over-specify (and burn time specifying states no user will reach).

### Breakage conditions
- AI systems gain the ability to instrument a running prototype, simulate realistic user paths, and auto-detect unspecified states — turning enumeration from a recall task into a mechanical discovery task
- Engineering frameworks mature to handle unspecified states with sensible, consistent defaults (e.g., standardized loading/error/empty patterns baked into component libraries), reducing the cost of under-specification to near zero
- The product team adopts a "ship-then-patch" cadence fast enough that discovering unspecified states in production and fixing them within hours is cheaper than pre-specifying them

### Attack
The load-bearing assumption is that state enumeration requires *experienced human recall* rather than *systematic traversal of a known taxonomy*. It doesn't. The taxonomy of interaction states is finite and well-documented — empty, loading, error, partial, overflow, permission-denied, offline, timeout, concurrent-edit. An AI agent that crawls a component tree, cross-references it against this taxonomy, and flags unspecified states would outperform a human designer's recall within two years, and it would never skip a state because it was tired on Friday afternoon. You're describing a checklist executor with good priors, and checklists are exactly what machines eat first. The "calibrated priors about which states matter" argument is real but narrow — it buys you prioritization, not monopoly, and A/B testing infrastructure can empirically answer "did this unspecified state hurt users?" faster than any designer's intuition.

### Verdict
COLLAPSES

### Residual value
Temporary prioritization heuristic for which unspecified states to fix first, replaceable by production telemetry within one release cycle.

---

## Lens 2: Post-Ship Forensic Diagnosis

### Claim
A human designer's irreducible value is performing post-ship interaction-level forensic diagnosis — distinguishing whether a feature failed due to wrong concept, wrong execution, wrong measurement, or wrong timing — by replaying actual user behavior against the designed path and producing falsifiable causal accounts.

### Mechanism
When a feature underperforms, the designer reconstructs the *intended* interaction sequence (what we expected users to do), overlays it against *actual* session data (what users did do), and identifies the divergence point. Crucially, the designer then classifies the failure mode: did users never find the feature (discovery failure)? Find it but misunderstand it (concept failure)? Understand it but struggle to operate it (execution failure)? Complete it but the metric didn't capture the value (measurement failure)? The classification matters because each mode demands a different response — killing the feature, redesigning it, fixing the UI, or fixing the instrumentation. Without this diagnosis, teams default to "the numbers are bad, kill it" or "the numbers are bad, try again," both of which destroy information.

### Capability gap
An AI can correlate session replays with outcome metrics, cluster drop-off patterns, and flag anomalies. What it cannot yet do is generate the *counterfactual*: "users did X, but the design intended Y, and the gap between X and Y was caused by Z." This requires holding two models simultaneously — the designer's intent model and the user's revealed behavior model — and reasoning about the mismatch. A non-designer operator lacks the intent model (they didn't design it, so they can't articulate what the expected path was with enough granularity to diagnose where it broke). An AI lacks the ability to reconstruct intent from artifacts alone, because intent includes unstated assumptions about user knowledge, prior feature exposure, and competitive context that were never written down.

### Breakage conditions
- Design intent becomes fully explicit in specifications (every expected user path is documented as a testable assertion), making intent reconstruction unnecessary because it was recorded at design time
- AI systems develop the ability to infer designer intent from the combination of design files, PRDs, Slack threads, and meeting transcripts — reconstructing the counterfactual from the document trail
- Organizations adopt continuous experimentation frameworks where every feature ships as an A/B test with pre-registered hypotheses, making post-hoc causal diagnosis unnecessary because the experiment design already isolates variables

### Attack
The weakest assumption here is that designer intent is *tacit knowledge only the designer can access*. In practice, most design intent is recoverable: the PRD states the goal, the design file shows the intended flow, the acceptance criteria define success. What's left is the designer's private theory of user psychology, and that theory is exactly the kind of soft, unfalsifiable reasoning that leads to expensive "redesign" cycles when the real problem was a slow API or bad copy. You're describing a diagnostician, but diagnosticians are valuable only when the diagnostic is hard. In most feature failures, the cause is obvious from the funnel data: users didn't click the button because it was below the fold, or they abandoned the form because it had twelve fields. The rare genuinely ambiguous failure — was this a concept problem or a timing problem? — occurs maybe twice a quarter, and paying a full-time senior designer to be on standby for bimonthly diagnosis is a COO's nightmare. This is confusing ROLE (I am the one who diagnoses) with OUTPUT (a correct diagnosis was produced), and a product analyst with session replay tooling produces equivalent output 80% of the time.

### Verdict
SURVIVES WEAKENED

### Residual value
Genuine value in the 20% of ambiguous failure modes where concept-vs-execution distinction requires holding the original design intent in working memory — but this is a consulting engagement, not a headcount.

---

## Lens 3: Compressing the Combinatorial Option Space

### Claim
A human designer's irreducible value is compressing a combinatorial explosion of AI-generated design options by rapidly identifying which candidates are structurally distinct versus superficially varied, eliminating 90% of the search space through heuristic pattern-matching so decision-makers choose among genuinely different approaches rather than cosmetic permutations.

### Mechanism
When AI generates 50 layout variations, most differ only in surface attributes (color, spacing, type weight) while sharing identical information architecture, interaction model, and navigation structure. A trained designer scans the set and clusters them into 3–5 *structurally distinct* families based on: where the primary action sits in the visual hierarchy, how information is sequenced, what the interaction model assumes about user intent, and which tradeoffs are being made (density vs. scannability, flexibility vs. guidance). The designer then selects one representative from each structural family, discarding the rest. This compression is valuable because evaluating 5 genuinely different options is tractable for a decision-making group; evaluating 50 superficially different options produces decision paralysis and defaults to executive taste, which is random.

### Capability gap
The structural similarity judgment requires understanding what *matters* to the user's task completion — is the position of the CTA cosmetic or does it change the user's decision sequence? An AI can cluster layouts by pixel similarity or component arrangement, but it cannot yet reliably judge which visual differences produce *behavioral* differences, because that judgment requires a model of how users parse visual hierarchy to form action plans. A non-designer operator lacks the vocabulary and trained perception to distinguish "these look different but work the same" from "these look similar but work differently." The designer's value is specifically in the mapping between visual structure and interaction consequence.

### Breakage conditions
- AI develops reliable behavioral prediction models that can simulate user interaction paths for each variant without live testing, making structural similarity judgments empirical rather than heuristic
- The cost of testing all 50 variants drops to near zero (e.g., through automated multivariate testing at scale), eliminating the need to pre-filter
- AI generation becomes controllable enough that you specify structural parameters upfront (information hierarchy, interaction model, navigation pattern) and only generate surface variations within each, making post-hoc compression unnecessary

### Attack
This is the most self-serving lens in the set. You're arguing that AI creates a *new* problem (too many options) that only a designer can solve — conveniently, the very person whose production role was just automated. But option compression is a generic skill, not a design-specific one. A product manager can learn to distinguish "these have different navigation models" from "these have different border radii" in a one-hour training session, because the structural dimensions are *nameable and finite*: information architecture, interaction model, visual hierarchy, content strategy. You don't need ten years of design training to learn a five-item checklist. Furthermore, the claim that AI can't judge behavioral difference is already eroding — large multimodal models can predict click heatmaps from screenshots with increasing accuracy, and within two years they'll cluster by predicted behavior, not pixel similarity. You've identified a real transitional problem but prescribed a permanent headcount for it. The role lasts 18 months.

### Verdict
COLLAPSES

### Residual value
Short-term facilitation value in the 1–2 year window before AI behavioral prediction matures, but the mechanism is teachable to non-designers and automatable shortly after.

---

## Lens 4: Structural Process Friction

### Claim
A human designer's irreducible value is functioning as structural process friction — a mandatory deliberation pause between "idea" and "code" — where the measurable output is not the designer's judgment but the rate of features that would have been shipped then immediately reverted.

### Mechanism
The designer's calendar presence in the workflow creates a non-optional delay between product decision and engineering execution. During this delay, the idea must be articulated clearly enough to brief the designer, which forces the proposer to confront their own vagueness. The designer then asks questions — not because designers are uniquely insightful, but because *anyone external to the original idea* would ask these questions, and the designer is the *structurally mandated* external person. Bad ideas die during this cooling-off period because they cannot survive the basic scrutiny of "what does the user actually see and do?" The designer's specific skill matters less than their *structural position*: they are the person who must be convinced before code is written, and that gatekeeping function filters out ~30% of ideas that would have consumed engineering cycles and been reverted.

### Capability gap
Strictly, there is no capability gap — any role could serve as this friction. The designer's advantage is that they are *already accepted* in this structural position by engineering and product culture. Replacing them with a "mandatory review step by a PM" or "AI pre-review" faces organizational resistance because the designer's role is *legitimized friction*. An AI cannot serve this function because teams will override or skip an AI gate ("it's just a bot, ship it"), whereas a human designer's objection carries social weight that creates genuine pause. The non-designer operator could theoretically fill this role, but organizations resist adding process steps that lack a named human accountable for the decision.

### Breakage conditions
- Organizations adopt automated quality gates (CI/CD checks for design system compliance, automated accessibility audits, AI-generated UX heuristic reviews) that provide friction without a human in the loop
- Engineering velocity culture shifts to "ship and revert" being cheaper than "deliberate and ship," making pre-ship friction a net cost rather than a net savings
- The team shrinks to the point where the designer IS the PM IS the engineer, eliminating the structural position entirely (common in AI-accelerated small teams)

### Attack
This is the most honest lens here — and the most damning. You've admitted the value isn't the designer's *skill* but their *calendar slot*. That's not a capability argument, it's a process argument, and process arguments are the first thing a cost-focused COO redesigns. If the value is "someone asks hard questions before we build," I can get that from a 30-minute weekly review with a senior PM, a design system linter in CI, and an AI agent that generates a "have you considered these states?" checklist on every new ticket. Total cost: ~$0/marginal. You've also conflated *legitimate friction* with *useful friction* — many designer-imposed delays are not "bad ideas dying" but "good ideas waiting three weeks for a Figma file." The 30% revert-prevention claim is unfalsifiable without a controlled experiment (which no one will run), and it's suspiciously close to the number a designer would *want* to be true to justify their process burden. This is a ROLE argument masquerading as an OUTPUT argument: you're saying "we need a designer because we need someone in this seat," which is circular.

### Verdict
COLLAPSES

### Residual value
Nothing — the friction function is real but not designer-specific, and cheaper substitutes exist.

---

## Lens 5: User Behavior Ledger and Switching-Cost Pricing

### Claim
A human designer's irreducible value is maintaining an accurate, continuously updated model of what the existing user base has *already learned* — specific gesture targets, navigation muscle memory, information hierarchy expectations — and quantifying the switching cost of proposed changes so the team makes relearning tradeoffs as explicit cost/benefit decisions rather than treating each release as if users have no prior state.

### Mechanism
Every shipped interface teaches users a set of behaviors: where to tap, what swipe directions do, which icon means what, where "settings" lives, how deep the navigation goes. These learned behaviors become user *assets* — they reduce cognitive load and increase task speed. A proposed change that moves, renames, or restructures these elements imposes a *switching cost*: users must unlearn the old pattern and learn the new one, during which error rates rise and satisfaction drops. The designer maintains a working model of these accumulated learned behaviors (not documented — *held in working memory from continuous product engagement*) and, when a change is proposed, estimates the switching cost: how many users are affected, how deeply ingrained the current behavior is (frequency × recency × motor involvement), and how large the proposed delta is. This estimate is then weighed against the benefit of the change. Without this function, teams systematically underestimate switching costs because the cost is invisible (it lives in users' heads) while the benefit of the new design is visible (it's in the mockup).

### Capability gap
An AI can analyze usage telemetry to determine *what users do* (click frequencies, navigation paths, time-on-task). What it cannot yet do is model *what users expect to happen* based on what they've learned — the difference between "users click X" (observable) and "users have internalized that X means Y" (latent). A non-designer operator can read the analytics but lacks the trained judgment to estimate switching cost magnitude: is moving the save button from top-right to bottom-right a minor annoyance (one session to relearn) or a major disruption (breaks motor memory built over years of daily use)? The designer's estimation draws on pattern-matching against prior ship-and-observe cycles where they witnessed the actual relearning curve, building calibrated intuition for switching cost magnitude that neither analytics nor AI currently replicate.

### Breakage conditions
- Telemetry systems advance to measure switching cost directly — e.g., tracking error rate spikes, task-time regressions, and rage clicks in the first N sessions after a change, creating an empirical switching cost metric that replaces estimation with measurement
- AI develops the ability to simulate user relearning curves by modeling habit formation from behavioral data (frequency, recency, motor complexity), making switching cost estimation a computation rather than a judgment call
- The product adopts a gradual rollout / feature flagging strategy where every change ships to 1% first, switching cost is measured empirically in that cohort, and the rollout decision is data-driven — eliminating the need for pre-ship estimation entirely

### Attack
The core claim is that the designer holds a *latent user behavior model in working memory* that can't be externalized or replicated. Prove it. Ask your designer to write down the top 20 learned behaviors in your product and their estimated switching costs — you'll get a vague, post-hoc narrative, not a precise ledger. This "mental model" is unfalsifiable: when the designer is right, it's because of their deep user understanding; when they're wrong, it's because the situation was unusually complex. That's not expertise, that's a Barnum statement. More practically: the switching cost estimation you describe is already partially automated. Amplitude, Mixpanel, and FullStory can flag behavioral pattern disruptions post-ship within hours. Yes, you're arguing for *pre-ship* estimation, but the value of pre-ship estimation is proportional to the cost of getting it wrong post-ship — and with feature flags and instant rollback, that cost is approaching zero. You're selling insurance against a risk that modern deployment practices have already mitigated. The designer's "calibrated intuition from prior ship-and-observe cycles" is also a sample size problem: one designer has seen maybe 50 significant UI changes ship in their career, which is not enough data to calibrate anything — it's enough to have strong opinions and survivorship bias.

### Verdict
SURVIVES WEAKENED

### Residual value
The *framing contribution* — forcing teams to ask "what is the switching cost?" before shipping — has genuine value, but the *estimation* itself is low-precision and increasingly replaceable by empirical measurement; the designer's lasting value is the question, not the answer.
