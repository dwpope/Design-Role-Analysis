After reading all eight clusters carefully, here are the gaps I see:

## Gap 1: Ambiguity Absorption / Decision Completeness

**Mechanism:** The designer takes vague product intent ("make onboarding better") and produces a specification complete enough that engineers face zero open interaction questions during implementation. The value isn't the quality of the decisions — it's that someone made the 200 micro-decisions (what happens on timeout? what if the list is empty? what does the disabled state look like?) so that every downstream worker can execute without blocking on undecided questions.

**Observable demonstration:** Count the number of Slack messages from engineers asking "what should happen when X?" Compare a team with a designer doing this work vs. one without. The designer's output isn't the mockup — it's the annotated state inventory: empty, loading, error, overflow, partial permission, degraded network, first-time vs. returning, etc.

**Why it might be missing:** The existing clusters focus on high-leverage, flattering activities (reframing, negotiation, taste). This is janitorial completeness work with no narrative appeal, so stress-test probes probably didn't think to name it.

---

## Gap 2: Sacrificial Artifact Production

**Mechanism:** The designer produces proposals that are *designed to be killed* — their function is to absorb organizational criticism, attract political energy to a concrete object rather than to people or strategies, and make stakeholders feel powerful through the act of rejection. The designer knowingly over-invests in a direction they expect to be vetoed so that the subsequent "real" proposal benefits from contrast effects and the stakeholders' sense of having exercised authority.

**Observable demonstration:** Track the ratio of proposals a designer produces to those that ship. A designer performing this function will have a deliberately low hit rate and will not appear distressed about rejected work. They will present the sacrificial option first and the viable option second.

**Why it might be missing:** This mechanism requires admitting that a significant portion of design labor is intentionally wasted, which is deeply status-lowering. Cluster 6 touches "deliberately imperfect" artifacts, but only in the context of live meetings — not the broader pattern of producing organizational lightning rods as a planned activity.

---

## Gap 3: Post-Ship Failure Forensics

**Mechanism:** After a feature ships and underperforms, the designer conducts interaction-level forensic diagnosis: distinguishing whether the failure was concept (wrong thing), execution (right thing, wrong implementation), measurement (instrumentation missed the actual behavior change), or context (market/timing). They produce a falsifiable causal account by replaying session recordings, mapping the actual interaction path against the designed path, and identifying the specific decision point where user behavior diverged from the model.

**Observable demonstration:** The designer produces a post-mortem artifact that names a specific interaction moment ("users see the modal but close it without reading — the trigger fires too early, not the copy") and proposes a test that would distinguish their explanation from the PM's explanation ("if we delay the trigger by 3 seconds and metrics don't change, the problem is the concept, not the timing").

**Why it might be missing:** Cluster 4 covers pre-production reframing. All existing clusters assume the designer's value is upstream of shipping. The post-ship diagnostic loop is where designers actually close the feedback cycle, but it's unglamorous and often reveals that the designer's own prior judgment was wrong.

---

## Gap 4: Disconfirmation Production

**Mechanism:** The designer uses their methodological standing (ability to run usability tests, contextual inquiries, prototype tests) to produce *evidence against* the team's current direction. Unlike Cluster 5's passive trust-ledger role (receiving uncomfortable truths), this is active evidence manufacturing — the designer deliberately constructs research conditions that test the team's weakest assumptions and then presents the results with institutional credibility that "user data" carries and mere opinion does not.

**Observable demonstration:** The designer runs a test that the PM didn't ask for, the results contradict the PM's roadmap, and the designer presents the findings in a format (video clips, task-failure rates) that makes them difficult to dismiss as anecdotal. The observable marker is *research the team didn't want conducted*.

**Why it might be missing:** This mechanism positions the designer as an organizational irritant who slows momentum and threatens sunk-cost commitments. It's the inverse of the flattering "reframing" narrative — here the designer isn't solving a problem but proving one exists that people are invested in ignoring.

---

## Gap 5: Option-Space Compression Under Time Pressure

**Mechanism:** As generative AI makes it trivially cheap to produce 50 plausible alternatives for any design surface, the bottleneck shifts from production to selection. The designer's function becomes making fast, irreversible cuts to a combinatorial explosion — not evaluating quality (Cluster 3) but *refusing to evaluate most options at all*, using heuristic pattern-matching to immediately discard 90% of the space and present 3–5 candidates that span the real decision axes. The value is in the speed of elimination, not the quality of judgment.

**Observable demonstration:** Give a designer and a non-designer the same 40 AI-generated layout variants and a 10-minute deadline. The designer will converge on a final set faster, and — critically — the set they pick will represent genuinely different structural approaches rather than surface variations. The non-designer will waste time comparing options that differ only cosmetically.

**Why it might be missing:** Cluster 3 frames the designer as a quality evaluator, which implies careful assessment. This mechanism is the opposite — it's about *not looking* at most options, which sounds like laziness rather than expertise. The existing framing also treats AI as a production threat, not as a generator of a new selection problem.

---

## Gap 6: Organizational Slowdown Function

**Mechanism:** The designer's presence in the process forces a mandatory deliberation pause between "idea" and "code." Not because the designer's deliberation is inherently superior, but because the ritual of design review, the lead time of producing specs, and the social norm of "waiting for design" creates a structural cooling-off period during which bad ideas die of natural causes. Remove the designer and the team ships faster — but also ships more things that should have died in the gap.

**Observable demonstration:** Compare the rate of features shipped then immediately reverted or abandoned in teams with and without a design process gate. The designer's value shows up not in what they improve but in what never gets built because the 3-day wait for mocks gave someone time to realize it was unnecessary.

**Why it might be missing:** This frames the designer as organizational friction — literally a speed bump. No designer would volunteer this self-description, and no stress-test probe would think to frame "making everything slower" as a value mechanism. But it's one of the most structurally robust functions because it doesn't depend on the designer's individual skill at all.

---

## Gap 7: Learned-Behavior Debt Accounting

**Mechanism:** The designer maintains a running ledger of what the existing user base has already been trained to do — muscle memory for gesture targets, expectations about where settings live, mental models of information hierarchy. When new features or redesigns are proposed, the designer prices the *switching cost* imposed on existing users and forces the team to make that tradeoff explicitly rather than treating every release as if users have no prior state. This is not coherence across teams (Cluster 7) but coherence *across time* — protecting the installed base's learned behaviors from the team's desire for novelty.

**Observable demonstration:** The designer blocks or modifies a proposed change by citing specific existing user behaviors: "the export button has been in the top-right for 3 years and we see 40K daily clicks — moving it to a menu saves screen space but imposes relearning cost on the entire base." The artifact is a switching-cost estimate attached to the design spec.

**Why it might be missing:** The existing clusters model the designer's organizational relationships (trust, politics, coordination) but not their relationship with the *historical user*. Temporal user-model maintenance is invisible work that only becomes apparent when someone *doesn't* do it and a redesign triggers user revolt.
