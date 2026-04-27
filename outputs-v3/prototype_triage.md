# Prototype Triage

How we decide what to prototype, who prototypes it, and what "done" looks like.

**Purpose:** Stop the "can you mock this up?" reflex. Make prototyping a deliberate choice tied to a decision, not a default first step.

**Co-owned by:** [Design Lead] + [PM Lead]
**Last updated:** [date]

---

## Step 1 — Should we prototype at all?

Before opening Figma, AI tools, or anything else, answer these three questions in writing (one line each is fine):

1. **What decision will this prototype force?**
   If you can't name the decision, you don't need a prototype. You need a conversation or a doc.

2. **Who needs to be convinced, and what would change their mind?**
   If the answer is "the team, generally" — that's not a decision. Name the person or role.

3. **What's the cheapest artifact that could move this decision forward?**
   Slack message → bullet list → sketch → wireframe → clickable prototype → coded prototype.
   Climb the ladder only when the rung below won't work.

**If any answer is fuzzy, don't prototype yet.** Sharpen the question first.

---

## Step 2 — Pick the tier

| Tier | What it's for | Who builds it | Tools | Time budget | Review needed |
|------|---------------|---------------|-------|-------------|---------------|
| **T1 — Internal alignment** | PM, eng, design agreeing on what we're talking about | PM, with AI | v0, Figma Make, Lovable, whiteboard | < 2 hours | None. Ship it to the channel. |
| **T2 — Stakeholder demo** | Showing a single exec or adjacent team a direction | PM or designer, with AI | Figma + AI, polished v0 | < 1 day | Light async design review (24h SLA) |
| **T3 — Decision-forcing artifact** | Steering committee, board, customer escalation, exec bet | Designer, possibly with PM input | Figma, hi-fi, real content | 1–3 days | Full design review before it goes out |
| **T4 — User-facing test** | Real users will see this and we'll act on what they do | Designer + research | Figma + research protocol, or coded prototype | 3–10 days | Full review + research review |

**Rule of thumb:** if the prototype's audience is *inside the building*, a PM with AI can probably do it. If the audience is *outside the building or above the VP line*, a designer should own it.

---

## Step 3 — Quality bar by tier

What "good enough" means at each tier. Don't over-build below your tier; don't under-build at or above it.

### T1 — Internal alignment
- Right shapes in roughly the right places
- Labels are real words, not lorem ipsum
- One state per screen is fine
- Visual polish: 2/10. Nobody cares.

### T2 — Stakeholder demo
- Real content where it affects comprehension
- Two or three key states (default, empty or error, one edge)
- Brand-adjacent, not pixel-perfect
- Visual polish: 5/10.

### T3 — Decision-forcing
- Real content throughout
- All states that affect the decision (including the ugly ones)
- Uses design system components
- Switching-cost note attached: "this changes X for Y users"
- Visual polish: 8/10.

### T4 — User-facing test
- Real content, real data shape
- Every state a user could hit during the test
- Functioning where it needs to be functional
- Research protocol attached
- Visual polish: 8/10. Polish doesn't help validity past this.

---

## Step 4 — Where design review fits

| Tier | Design involvement |
|------|-------------------|
| T1 | None required. Optional async glance if the PM wants it. |
| T2 | Async review (Slack thread or Loom) within 24h. Designer flags risks; PM decides. |
| T3 | Sync review *before* the prototype goes to its audience. Designer can block. |
| T4 | Sync review + research review. Both must sign off. |

**Why a designer can block T3 and T4 but not T1/T2:** the higher tiers compound — they shape brand, system, and user expectations beyond the immediate decision. Lower tiers don't.

---

## Step 5 — When to escalate a tier

Sometimes a T1 needs to become a T3 mid-flight. Trigger conditions:

- The audience changed (now an exec is in the room)
- The decision got bigger (this prototype will set the pattern for the next 6 months)
- The cost of being wrong went up (a customer or regulator will see it)
- Someone outside the building will see it (jump to T2 minimum)

When this happens, **stop, escalate, redo at the right tier.** Do not ship a T1 to a T3 audience. The cost is invisible damage to how the org sees product quality.

---

## Step 6 — What we explicitly don't prototype

- **Things we've already decided.** Prototypes are for unresolved questions, not for celebrating answers.
- **Things a one-pager would settle.** If the question is "should we do A or B?" and both are well-understood, write the memo. Faster, more durable.
- **Things to "see what AI generates."** Generation isn't a substitute for a question. If you don't know what you're looking for, you won't recognize it.
- **Anything to make a meeting feel productive.** If the prototype exists to fill agenda time, kill it.

---

## Anti-patterns we're trying to kill

- **The Friday Mockup.** "Can you mock this up by Friday for the steering committee?" — with no question attached. Reply with the three questions in Step 1.
- **Tier-mismatched polish.** A T1 with custom illustrations. A T3 with placeholder copy. Both are signs the maker didn't pick a tier.
- **The prototype that was actually a spec.** If engineering is going to build directly from this, it's not a prototype, it's a design. Different process, different review.
- **Decision drift.** A T2 prototype gets shown around, decisions accrete around it, and it ends up shipping. If a prototype's audience grows, escalate the tier (Step 5).

---

## What this changes

**For PMs:** more autonomy on T1 and T2. Faster validation loops. Clearer signal on when you actually need design.

**For designers:** less reactive prototype work. More time on T3/T4 and on shaping the prototypes upstream. Design review becomes a real gate, not a courtesy.

**For the org:** prototypes become decision instruments, not deliverables. Volume goes up; thrash goes down.

---

## Open questions for the team

- Does T2 need its own SLA on async review, or is 24h fine?
- Should T3 require a written one-pager alongside the prototype, or is the prototype itself the artifact?
- Where does design-engineering sit in this — own T4, or pair across T2–T4?
- What's the escalation path when a designer wants to block a T3 and the PM disagrees?

These get resolved in the first month of using this. Don't pre-solve them.

---

*This is a living doc. If a tier mismatch keeps happening, the fix is in the doc, not in the people.*
