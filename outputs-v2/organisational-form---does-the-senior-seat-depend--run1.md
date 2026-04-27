## Lens
Organisational form — does the senior seat depend on 50+ person product orgs surviving

## Claim
The senior designer's primary value is serving as the cross-functional coherence function in organisations too large for any single product manager or engineer to hold the full state of user-facing decisions across surfaces.

## Mechanism
In organisations with 50+ people shipping product, decisions about interaction patterns, information hierarchy, and visual language fragment across multiple squads operating in parallel. Each squad optimises locally. The senior designer maintains a mental model of the *entire surface area* a user touches and intervenes when Squad A's navigation pattern contradicts Squad B's, or when three teams independently invent three different confirmation dialogs. This is not aesthetic preference — it is state management across a distributed system of human decision-makers. The output is not pixels; it is the detection and resolution of cross-squad incoherence before it ships. This requires persistent context about in-flight work across teams, attendance in multiple planning forums, and the organisational authority to block or redirect work — a coordination role that happens to require design fluency.

## Capability gap
An AI + non-designer operator cannot replicate this because the inputs are not documents or screens — they are hallway conversations, Slack threads, Figma branches in draft, unstated assumptions in PRs, and the political context of why a PM chose a particular framing. The designer synthesises signals that are never centralised in any system an AI agent could index. A design system enforces consistency of *components*; the coherence function operates on *intent and sequence* across features that no single tool observes end-to-end.

## Breakage conditions
- Organisations flatten to <20 people shipping product, where a single PM or founder can hold full surface-area state without a dedicated coherence role
- Product development moves to a monorepo-style single-agent loop where one AI agent holds context across all surfaces, eliminating the distributed-human-decision problem entirely
- Tooling evolves to make cross-squad incoherence automatically detectable (e.g., an agent that monitors all in-flight Figma branches, PRs, and specs simultaneously and flags contradictions), reducing the role to reviewing alerts rather than proactively synthesising

## Attack
This argument is load-bearing on the assumption that 50+ person product orgs remain the dominant organisational form — but the same AI capabilities that threaten individual designer tasks also threaten org size itself. If agentic AI lets a 12-person company ship what previously required 60, the coordination overhead that justifies a senior designer evaporates not because AI replaces the designer, but because AI *deletes the org structure that created the role*. The weakest assumption is that cross-squad incoherence is hard to detect: it is hard today because it lives in unstructured human communication, but an AI agent with access to Figma, Linear, Slack, and the codebase simultaneously could flag most contradictions faster than any human walking between standups. Finally, this is classic role-output confusion: the *output* is "coherent product," and the argument defends a *role* that was the cheapest way to produce that output in a pre-AI org chart. The COO should ask whether a product-literate AI agent reporting to one senior PM produces the same coherence at 20% of the cost.

## Verdict
SURVIVES WEAKENED

## Residual value
The coherence function retains value in the shrinking set of organisations that remain large enough to have distributed human decision-making, but the population of such orgs — and therefore the total number of seats — contracts sharply as AI compresses team sizes.
