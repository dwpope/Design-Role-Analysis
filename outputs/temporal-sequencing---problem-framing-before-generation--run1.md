## Lens
Temporal sequencing — problem framing before generation

## Claim
A human designer's irreducible contribution is constraining the problem space *before* generation begins — deciding what question the AI should answer, not improving its answers.

## Mechanism
Design production (layouts, components, variations) is a generation task that AI handles well given a sufficiently specified prompt. But specifying that prompt requires upstream work: identifying which user behaviour is actually problematic, distinguishing symptoms from causes in usage data, deciding which of several valid framings of a problem will produce the highest-leverage intervention, and defining acceptance criteria that encode business and user constraints simultaneously. This problem-framing work is a sequence of judgment calls under ambiguity where the cost of a wrong frame compounds — a well-executed solution to a mis-framed problem wastes the entire downstream pipeline. The designer is functioning as a problem-constraint editor: narrowing an infinite solution space to a tractable one before any generation occurs.

## Capability gap
A non-designer operator using AI tools can generate and evaluate candidate solutions *within* a frame, but selecting the frame itself requires pattern-matching across live user behaviour, business model mechanics, and technical system constraints simultaneously. This is not a single-query retrieval task — it requires iterative, adversarial interrogation of stakeholders who themselves don't know what they want, synthesised against observed (not reported) user behaviour. The gap exists because the input to this process is organisational context that is largely unwritten, politically contested, and changes week to week. An AI cannot independently acquire this context; someone must hold and update it.

## Breakage conditions
- AI agents gain persistent, autonomous access to product analytics, user session recordings, and stakeholder communication channels, enabling them to build and maintain their own organisational context model.
- A product manager or engineer with lightweight training can perform problem-framing at 80% quality, and the 20% delta doesn't justify a dedicated headcount.
- The organisation shifts to a rapid-experiment model where framing quality matters less than iteration speed — ship five framings, measure, kill four.

## Attack
The weakest assumption is that problem-framing requires a *designer* specifically rather than any sufficiently skilled analytical person embedded in the product team. A product manager already does adjacent work — user research synthesis, prioritisation, requirements definition. The claim smuggles in a premise that designers have a monopoly on problem-framing, but what they actually have is a *habit* of doing it, not a *capability* others lack. Within three years, an AI agent with persistent access to analytics, session replays, and Slack history can draft problem frames that a PM reviews and approves — the same deskilling pattern that happened to production work now migrates upstream. This isn't confusing role with output, but it *is* confusing current workflow with necessary workflow: the framing work survives, but the dedicated framing *person* may not.

## Verdict
SURVIVES WEAKENED

## Residual value
The problem-framing function persists as essential work, but it migrates from a dedicated designer role to a distributed capability augmented by AI tooling — justifying fewer, more senior designers embedded as judgment-layer editors rather than a scaled design team.
