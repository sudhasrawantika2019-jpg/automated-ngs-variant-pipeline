#!/usr/bin/env bash

set -euo pipefail

OUTPUT="results/alignment"
BAM="$OUTPUT/DRR977229_sorted.bam"
FINAL="$OUTPUT/DRR977229_markdup.bam"

mkdir -p "$OUTPUT"

echo "Grouping reads and preparing mate information"

samtools collate -@ 2 -u -O "$BAM" |
samtools fixmate -@ 2 -m -u - - |
samtools sort -@ 2 -m 512M \
    -o "$OUTPUT/DRR977229_fixmate_sorted.bam" -

echo "Marking duplicate reads"

samtools markdup -@ 2 -s \
    "$OUTPUT/DRR977229_fixmate_sorted.bam" \
    "$FINAL" \
    2> "$OUTPUT/duplicate_metrics.txt"

echo "Validating duplicate-marked BAM"

samtools quickcheck -v "$FINAL"

samtools index "$FINAL"

echo "Generating post-marking statistics"

samtools flagstat -@ 4 "$FINAL" |
    tee "$OUTPUT/flagstat_markdup.txt"

echo "Duplicate marking completed"
