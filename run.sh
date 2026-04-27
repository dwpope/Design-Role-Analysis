#!/bin/bash
set -e

LENSES=(
  "Accountability and liability"
  "Organisational politics and stakeholder navigation"
  "Taste verification of AI output"
  "Temporal sequencing — problem framing before generation"
  "Out-of-distribution problems"
  "Coordination surface across PM / eng / legal / research"
  "Regulatory and compliance adversarial interpretation"
  "Labor market structure and role economics"
)

TEMPLATE=$(cat prompt-template.md)

for LENS in "${LENSES[@]}"; do
  SLUG=$(echo "$LENS" | tr '[:upper:]' '[:lower:]' \
    | tr -c 'a-z0-9' '-' | sed 's/-\+/-/g; s/^-\|-$//g')
  
  echo "=== $LENS ==="
  
  for RUN in 1 2 3; do
    echo "  Run $RUN/3..."
    PROMPT="${TEMPLATE//\{\{LENS\}\}/$LENS}"
    claude -p "$PROMPT" > "outputs/${SLUG}-run${RUN}.md"
  done
done

echo ""
echo "=== Stage 1: Clustering ==="
ALL_RUNS=$(for f in outputs/*-run*.md; do 
  echo "--- $(basename "$f") ---"
  cat "$f"
  echo
done)

claude -p "Below are 24 stress-tested arguments for human 
designer value — 8 lenses, run 3 times each.

Your ONLY job in this pass is to cluster them. Identify the 
distinct underlying mechanisms. Arguments wearing different 
clothes should be grouped. For each cluster, output:

## Cluster [N]: [short name]
**Mechanism:** [2–3 sentences on what the underlying claim 
actually is]
**Runs in this cluster:** [list filenames]
**Survival pattern:** [how many of those runs had verdict 
SURVIVES INTACT vs SURVIVES WEAKENED vs COLLAPSES]
**Strongest attack across the cluster:** [2–3 sentences]

Do not rank. Do not give career advice. Just cluster.

=== ARGUMENTS ===
$ALL_RUNS" > outputs/_clusters.md

echo ""
echo "=== Stage 2: Ranking and betting ==="
CLUSTERS=$(cat outputs/_clusters.md)

claude -p "Below are clustered mechanisms from a stress test 
on human designer value under AI. Each cluster shows how many 
runs survived their attack.

1. RANK the clusters by robustness. A cluster where 3 of 3 
runs survived is stronger than one where 1 of 3 survived. 
Weight survival rate heavily. Order by robustness, not appeal.

2. BET — if I staked my career positioning on the top 2 
clusters, what would I need to be visibly good at, and what 
would I need to stop doing because it's the vulnerable part?

Be blunt. No hedging.

=== CLUSTERS ===
$CLUSTERS" > outputs/_synthesis.md

echo ""
echo "Done. See outputs/_clusters.md and outputs/_synthesis.md"
