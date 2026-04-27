# Plan: Gaining Technical Influence

The goal is not to become an engineer. It's to be the designer engineers respect enough to *trust your judgment on technical trade-offs* — which means you stop being routed around when the architecture decisions get made.

**One-line target:** within 6 months, a senior engineer copies you on an architectural RFC because they want your read on it, not because they have to.

---

## Why this is a different move from the PM one

PM influence is about *judgment in their domain* (priorities, scope, business). Technical influence is about *credibility with their constraints* (cost, complexity, debt, risk). The leverage looks similar but the failure modes are different:

- **With PMs:** the failure is being seen as a service. Fix: talk in their conclusions.
- **With engineers:** the failure is being seen as naive about cost. Fix: talk in their constraints.

Engineers don't care if you can code. They care if you understand *why a thing is hard* and don't waste their time with designs that ignore reality.

---

## What "technical influence" actually means

Three layers, again in order:

1. **Cost-awareness credibility.** Engineers believe you understand the cost of what you're asking for, in their currency (complexity, time, debt). You don't have to estimate accurately — you have to ask the right questions before designing.
2. **Architecture-awareness credibility.** You know enough about how the system is built to anticipate which design moves are cheap, expensive, or impossible. You can read an architecture diagram and ask the right next question.
3. **Trade-off credibility.** Engineers trust you to weigh design quality against engineering cost honestly, not advocate for design at all costs. This is the rarest and most valuable form.

Most designers stop at #1 and proudly call themselves "engineering-friendly." That's not influence; that's just being polite. The real seat is #3.

---

## What to acquire

### Skills (in priority order)

1. **Reading code well enough to navigate the repo.** Not write it — read it. Find the file where a given component lives. Skim a PR diff and roughly understand what's changing. This skill alone shifts how engineers see you, because most designers can't do it.
2. **Understanding the system at the level of "what calls what."** You don't need to know how the auth service is implemented. You need to know that auth talks to billing which talks to entitlements, and a change in one ripples to the others.
3. **Knowing the cost shape of common asks.** What's cheap (CSS tweaks, copy changes, swapping a component), what's medium (new API endpoint, new state in the store), what's expensive (data model change, new infrastructure, anything async). You don't need exact numbers — you need correct categories.
4. **Speaking the language of the team's stack.** If your team uses React + GraphQL + Postgres, learn what each of those is *for* and what their characteristic constraints are. Wikipedia-deep is fine. You're not building; you're conversing.
5. **Understanding the team's debt.** Every team has 2–3 known landmines — "don't touch the pricing service," "the legacy onboarding flow is held together with tape." Knowing these makes you instantly more useful in scoping conversations.

### Knowledge (working, not deep)

- The architecture diagram, if one exists. Ask for it.
- The team's deployment cadence (continuous? weekly? quarterly?)
- The current top 3 engineering priorities or initiatives (often *not* the same as the product roadmap)
- The team's biggest current pain — flaky tests, slow CI, a particular service, on-call burden

If you can't name these in a hallway conversation, fix this before doing anything else.

---

## Tactics — first 90 days

### Month 1 — Earn read-only access and use it

- **Ask for repo access (read-only).** Frame it as "I want to be able to find things myself instead of asking." Most teams will grant it instantly. The fact that you asked changes how you're seen.
- **Read 5 PRs per week from your team.** Don't comment. Just read. Watch what they argue about, what gets praised, what gets pushed back on. This is the equivalent of sitting in their meetings.
- **Set up a recurring 1:1 with one senior engineer.** Same Trust-Ledger move as before. No agenda, 25 minutes. Ask what's frustrating them; don't pitch design solutions.
- **Attend one engineering planning or refinement session as an observer.** Tell them upfront you're there to listen, not contribute. Don't break the rule.
- **Learn the architecture.** Ask a tech lead to spend 30 minutes walking you through how the system fits together. Take notes. Refer back to them later, visibly.

### Month 2 — Start showing the work

Three small artifacts that signal the shift:

**Option A: Attach an "engineering cost note" to your design proposals.**
Half a page at the bottom of every design doc: *"Cheap: X. Medium-cost: Y. Expensive but worth considering: Z. Probably not worth it: W."* You'll get this wrong sometimes. Engineers will correct you. That's the point — you're inviting calibration. After a month of this, your cost intuitions improve faster than any course.

**Option B: Start a "design system tech debt" log.**
List the cases where the design system is forcing engineers into bad patterns or vice versa. Share it with the design system maintainer and one senior engineer. This positions you as someone who sees the system as a system, not as a designer who ships pixels.

**Option C: Write up one design decision in engineering format.**
Not a Figma file. A short doc with: problem, options considered, trade-offs, decision, consequences. The format engineers use for ADRs (architecture decision records). Hand it to a tech lead and ask "is this useful?" The answer is almost always yes.

### Month 3 — Get into the technical rooms

By now, one or two engineers should be sending you things unsolicited — "thought you'd want to see this PR," "we're discussing X, do you have a view?" That's the leverage signal opening.

Use it to test:

- Being invited to architecture or RFC reviews (not as a presenter — as a reviewer)
- Being CC'd on technical decisions that affect UX before the decision is made
- Co-authoring a doc with a tech lead on a cross-cutting concern (accessibility, performance, error handling, telemetry)

If none of these happen by month 3, your visible engagement isn't high enough yet. Increase the PR-reading rate and ship one more cost-aware artifact.

---

## Specific behaviors to start, stop, and watch

### Start
- Asking "what would make this cheaper?" before "what would make this better?" in design reviews with engineers in the room.
- Quoting their constraints back to them. "I know we're trying to keep the bundle under X, so I went with Y." Engineers light up when designers prove they were listening.
- Using their language for components and concepts. If they call it a "drawer," don't call it a "modal." If they call it the "checkout flow," don't call it the "purchase journey."
- Volunteering to write the bug ticket when something visual is broken. Two minutes of effort, big perception change.

### Stop
- Saying "from a design perspective." Same as the PM doc — it cues a discount.
- Asking for "one more iteration" without naming what the iteration will resolve. Engineers track open loops; vague iteration requests read as scope creep.
- Treating engineering pushback as a negotiation tactic. Sometimes the answer is "we genuinely cannot do that." Believe them the first time.
- Showing up at architecture conversations with a design opinion as your first contribution. Listen to two before you offer one.

### Watch
- When you flag a UX issue, do engineers ask "how should we fix it?" or do they ask "is this real / how bad is it?" The first means you have credibility; the second means you're still being audited.
- Are engineers volunteering technical context to you, or do you have to extract it? Volunteering = trust.
- Are you being added to PR reviews that have UX implications? That's the seat.

---

## The conversation with your tech lead

Around month 3, find the senior engineer or tech lead you most respect on your team and ask:

> "I want to be more useful at the technical layer — not coding, but better at the trade-off conversations. What's the most useful thing I could understand about how this system works?"

Their answer tells you what they wish designers understood. Go learn that thing specifically. Come back in a month and demonstrate you did.

---

## Anti-patterns specific to designers trying this

- **The "I used to code" trap.** Don't lead with this, ever. Engineers calibrate based on what you do now, not what you did. Bringing up old coding bona fides reads as insecure. Just demonstrate current understanding.
- **The "let me code it myself" trap.** Resist this even if you can. The role you're building isn't "designer who codes." It's "designer with technical judgment." Coding the thing yourself often *reduces* your influence, because it positions you as a junior engineer instead of a senior decision-maker.
- **The performative-curiosity trap.** Asking "smart" questions you already know the answer to, to demonstrate technical chops. Engineers spot this in seconds. Ask real questions about real things you don't understand.
- **The advocacy trap.** Becoming the loudest internal voice for "good engineering practices" (testing, refactoring, accessibility). It's not your seat. Support it when asked; don't lead with it. Engineers resent designers who lecture them on engineering virtues.
- **The "design system as engineering" trap.** Treating design-system work as your technical contribution. It's not — most engineers see design systems as a designer's tool, not engineering. Own it well, but don't claim it as technical influence.

---

## What "you've made it" looks like

- An engineer pings you on Slack to ask "what would you do here?" before a technical decision is final.
- You get invited to RFC reviews and architecture discussions where UX is upstream of the decision.
- A senior engineer cites your cost-awareness in a 1:1 as a reason they enjoy working with you.
- You're consulted on which projects are "worth the engineering cost" — which is the engineering equivalent of being asked to prioritize.

When two of these are true, you have technical influence. When all four are true, you've built the rarest designer profile in the industry: someone trusted by both sides of the build.

---

## How this combines with the PM influence plan

The two plans converge. PM influence plus technical influence is what produces the seat the synthesis points at:

- PMs trust you on *what's worth doing*.
- Engineers trust you on *what it costs*.
- You're the only person in the room who can hold both honestly.

That's the seat. The synthesis calls this "killing the wrong problem with evidence no one else has." This is the operational version: the evidence is *commercial trade-off + technical cost*, and you're the only one carrying both.

Don't try to do both plans at once. Do the PM one first if your org is product-led, the technical one first if your org is engineering-led. Six months on each. After a year you're a different professional.
