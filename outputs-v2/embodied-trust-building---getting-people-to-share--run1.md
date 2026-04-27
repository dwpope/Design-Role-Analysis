## Lens
Embodied trust building — getting people to share the real reasons things failed, over repeated low-stakes interactions

## Claim
A human designer uniquely functions as a repeatable, low-stakes confessional interface through which organizational actors reveal the actual (not stated) reasons products fail with users.

## Mechanism
Design reviews, critique sessions, usability debriefs, and hallway conversations create a recurring ritual where stakeholders and engineers disclose information they would not surface in formal channels — the PM who knows the onboarding flow was shipped broken because of a deadline they set, the engineer who admits the error state was never built, the support lead who has a spreadsheet of complaints they stopped escalating. The designer accumulates this information across dozens of micro-interactions because they occupy a structurally non-threatening position: they lack hiring/firing authority, they are understood to be "making things better" rather than auditing performance, and their repeated presence in cross-functional touchpoints normalizes disclosure. The output is not a deliverable — it is a continuously updated, embodied model of where the organization is lying to itself about product quality. This model informs which problems actually get worked on versus which problems the roadmap claims exist.

## Capability gap
An AI system cannot sit in the break room after a failed launch and notice that the lead engineer changes the subject when the search feature comes up. A non-designer operator running AI tools lacks the structural alibi — they are perceived as "the person running the tool," not as a peer with craft authority whose opinion on quality carries social weight. The trust accrual is a function of physical/temporal co-presence and perceived professional identity, neither of which transfer to a tool operator who arrived when the AI did.

## Breakage conditions
- The organization moves to fully remote/async work with no recurring synchronous cross-functional rituals, eliminating the micro-interactions where disclosure happens
- The designer is siloed into a "design pod" that only interfaces with a product manager intermediary, destroying the direct contact surface with engineering, support, and sales
- The organization develops a genuine blameless postmortem culture with strong facilitation, making the informal confessional channel redundant to a formal one

## Attack
This argument confuses ROLE with OUTPUT. The actual output is "accurate diagnosis of why things failed" — and that output can be sourced from instrumented analytics, session recordings analyzed by AI, support ticket clustering, and structured retrospectives facilitated by any competent operator. The claim that people only reveal truth to a designer over coffee is romanticism dressed as organizational theory. Within three years, agentic AI parsing Slack history, Jira comment sentiment, and support transcripts will surface the same "where are we lying to ourselves" map without requiring a $140K salary to wander between meetings accumulating vibes. The weakest assumption is that informal disclosure is the *primary* channel for ground truth — in most orgs, the data already exists in tickets and logs; nobody is reading it, which is a process failure, not a headcount problem.

## Verdict
SURVIVES WEAKENED

## Residual value
In organizations with high political complexity and low data maturity, a trusted human intermediary still extracts signal that no system is instrumented to capture — but the number of organizations where this is the binding constraint shrinks as observability tooling improves.
