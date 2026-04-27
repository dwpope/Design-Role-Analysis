#!/bin/bash
set -e

mkdir -p outputs-v3

PRIOR_LENSES=""
for f in outputs/*-run*.md outputs-v2/*-run*.md; do
  if [ -f "$f" ]; then
    PRIOR_LENSES="$PRIOR_LENSES
--- $(basename "$f") ---
$(cat "$f")
"
  fi
done

PRIOR_CLUSTERS=""
[ -f outputs/_clusters.md ] && PRIOR_CLUSTERS="$PRIOR_CLUSTERS
$(cat outputs/_clusters.md)"
[ -f outputs-v2/_clusters.md ] && PRIOR_CLUSTERS="$PRIOR_CLUSTERS
$(cat outputs-v2/_clusters.md)"

echo "=== Stage 1: Gap analysis ==="
claude -p "Below are clusters of mechanisms that have been explored in a stress test on human designer value under AI.

Your job is to identify GAPS — mechanisms that must plausibly exist for designers to add value but are NOT represented in these clusters. Apply these constraints:

- Do not propose vague meta-perspectives (ethics, sustainability, long-term thinking, holistic). These are too unfalsifiable to test.
- Do not propose restatements of existing clusters with different vocabulary. Read the existing clusters carefully first.
- Each gap must name a concrete mechanism — what is the designer actually doing, and what observable artefact or behaviour would demonstrate it?
- Prefer mechanisms that are uncomfortable, contrarian, or status-lowering for designers. The most defensible ground is often the least flattering.

Output 5–8 candidate gaps. For each:

## Gap [N]: [short name]
**Mechanism:** [2 sentences]
**Observable demonstration:** [what someone could watch a designer do that shows this is happening]
**Why it might be missing:** [1 sentence on why prior lenses didn't catch it]

=== EXISTING CLUSTERS ===
$PRIOR_CLUSTERS" > outputs-v3/_gaps.md

echo ""
echo "=== Stage 2: Originality check ==="
GAPS=$(cat outputs-v3/_gaps.md)

claude -p "Below are candidate gap-lenses for a stress test, followed by the existing lenses already covered.

For each candidate gap, decide: is it GENUINELY ORTHOGONAL to the existing lenses, or is it a RESTATEMENT in different vocabulary?

Be strict. If a candidate's mechanism overlaps substantially with an existing cluster's mechanism, mark it RESTATEMENT even if the framing is novel.

Output:

## Gap [N]: [name]
**Verdict:** ORTHOGONAL or RESTATEMENT
**Reasoning:** [1–2 sentences]
**If orthogonal, the lens to run:** [a clean one-line lens statement suitable for the stress test prompt]

=== CANDIDATES ===
$GAPS

=== EXISTING LENSES ===
$PRIOR_LENSES" > outputs-v3/_validated.md

echo ""
echo "=== Stage 3: Extract orthogonal lenses ==="
LENSES_RAW=$(cat outputs-v3/_validated.md)

claude -p "Below is a validation document. Extract ONLY the lens statements from gaps marked ORTHOGONAL. Output them as a plain list, one per line, no numbering, no markdown, no commentary. Each line should be a complete lens statement ready to use as input to a stress test.

If no gaps are orthogonal, output the single word: NONE

=== DOCUMENT ===
$LENSES_RAW" > outputs-v3/_lens_list.txt

if grep -q "^NONE$" outputs-v3/_lens_list.txt; then
  echo ""
  echo "No genuinely orthogonal lenses found. The existing lenses appear to cover the question space. See outputs-v3/_validated.md for reasoning."
  exit 0
fi

echo ""
echo "=== Stage 4: Stress test on new lenses ==="
TEMPLATE=$(cat prompt-template.md)

while IFS= read -r LENS; do
  [ -z "$LENS" ] && continue
  
  SLUG=$(echo "$LENS" | tr '[:upper:]' '[:lower:]' | tr -c 'a-z0-9' '-' | sed 's/-\+/-/g; s/^-\|-$//g' | cut -c1-50)
  
  echo "=== $LENS ==="
  
  for RUN in 1 2 3; do
    echo "  Run $RUN/3..."
    PROMPT="${TEMPLATE//\{\{LENS\}\}/$LENS}"
    claude -p "$PROMPT" > "outputs-v3/${SLUG}-run${RUN}.md"
  done
done < outputs-v3/_lens_list.txt

echo ""
echo "=== Stage 5: Cluster new runs ==="
NEW_RUNS=$(for f in outputs-v3/*-run*.md; do 
  echo "--- $(basename "$f") ---"
  cat "$f"
  echo
done)

claude -p "Below are stress-tested arguments from newly discovered lenses. Cluster them into distinct mechanisms.

For each cluster:

## Cluster [N]: [short name]
**Mechanism:** [2–3 sentences]
**Runs in this cluster:** [filenames]
**Survival pattern:** [INTACT / WEAKENED / COLLAPSES counts]
**Strongest attack:** [2–3 sentences]

=== ARGUMENTS ===
$NEW_RUNS" > outputs-v3/_clusters.md

echo ""
echo "=== Stage 6: Final integrated synthesis ==="
V1_SYNTH=$(cat outputs/_synthesis.md 2>/dev/null || echo "Not available")
V2_SYNTH=$(cat outputs-v2/_synthesis.md 2>/dev/null || echo "Not available")
V3_CLUSTERS=$(cat outputs-v3/_clusters.md)

claude -p "I have run three rounds of stress testing on human designer value under AI. Round 1: 8 original lenses. Round 2: 4 EQ and organisational form lenses. Round 3: lenses discovered through gap analysis.

Do four things:

1. INTEGRATE — do the new clusters merge into existing ones, or are they genuinely new?
2. CHALLENGE — does any new cluster weaken or invalidate prior bets?
3. FINAL RANKING — definitive ranking across all clusters from all three rounds.
4. FINAL BET — top 2 mechanisms after three rounds. What to be visibly good at, what to stop doing, what changed.

If the prior bet still holds, say so plainly. Don't manufacture change. Don't preserve the bet out of consistency. Rank as evidence dictates.

=== PRIOR_V1 ===
$V1_SYNTH

=== PRIOR_V2 ===
$V2_SYNTH

=== NEW ===
$V3_CLUSTERS" > outputs-v3/_synthesis.md

echo ""
echo "Done. See outputs-v3/_synthesis.md"
