#!/bin/bash
set -e

LENSES=(
  "Organisational form — does the senior seat depend on 50+ person product orgs surviving"
  "Embodied trust building — getting people to share the real reasons things failed, over repeated low-stakes interactions"
  "Live conflict navigation — de-escalating a room in real time, turning multi-party fights into single decisions"
  "Read-the-room calibration — sensing affective state of stakeholders and adjusting proposals in the moment"
)

TEMPLATE=$(cat prompt-template.md)

for LENS in "${LENSES[@]}"; do
  SLUG=$(echo "$LENS" | tr '[:upper:]' '[:lower:]' \
    | tr -c 'a-z0-9' '-' | sed 's/-\+/-/g; s/^-\|-$//g' \
    | cut -c1-50)
  
  echo "=== $LENS ==="
  
  for RUN in 1 2 3; do
    echo "  Run $RUN/3..."
    PROMPT="${TEMPLATE//\{\{LENS\}\}/$LENS}"
    claude -p "$PROMPT" > "outputs-v2/${SLUG}-run${RUN}.md"
  done
done

echo ""
echo "=== Stage 1: Clustering (v2 lenses only) ==="
ALL_RUNS=$(for f in outputs-v2/*-run*.md; do 
  echo "--- $(basename "$f") ---"
  cat "$f"
  echo
done)

claude -p "Below are 12 stress-tested arguments for human 
designer value across 4 new lenses (organisational form and 
three EQ-related mechanisms), run 3 times each.

Cluster the 12 runs into distinct underlying mechanisms. For 
each cluster, output:

## Cluster [N]: [short name]
**Mechanism:** [2–3 sentences]
**Runs in this cluster:** [list filenames]
**Survival pattern:** [SURVIVES INTACT / WEAKENED / COLLAPSES counts]
**Strongest attack across the cluster:** [2–3 sentences]

Do not rank yet. Just cluster.

=== ARGUMENTS ===
$ALL_RUNS" > outputs-v2/_clusters.md

echo ""
echo "=== Stage 2: Integrated synthesis with v1 ==="
V1_SYNTHESIS=$(cat outputs/_synthesis.md)
V2_CLUSTERS=$(cat outputs-v2/_clusters.md)

claude -p "I previously ran a stress test on human designer 
value under AI across 8 lenses, producing 4 clusters and a 
career bet. That synthesis is below as PRIOR.

I have now run 4 additional lenses: organisational form, 
embodied trust building, live conflict navigation, and 
read-the-room calibration. The new clusters are below as NEW.

Do four things:

1. INTEGRATE — do the new clusters merge into the existing 4, 
   or do they form genuinely new clusters? Be specific about 
   which.

2. CHALLENGE THE PRIOR — does any new cluster invalidate or 
   significantly weaken the original bet? In particular: does 
   the organisational form lens suggest the entire '1 senior 
   seat per org' framing might be unstable?

3. RE-RANK — produce a fresh ranking across all clusters 
   (original 4 + any genuinely new ones). Weight survival 
   rate and residual defensibility.

4. UPDATED BET — if the top 2 has changed, say so explicitly. 
   What should I be visibly good at now? What should I stop 
   doing? What's different from the prior bet?

Be blunt. If the prior bet still holds, say so. If it 
fundamentally shifts, say that clearly.

=== PRIOR ===
$V1_SYNTHESIS

=== NEW ===
$V2_CLUSTERS" > outputs-v2/_synthesis.md

echo ""
echo "Done. See outputs-v2/_synthesis.md"
