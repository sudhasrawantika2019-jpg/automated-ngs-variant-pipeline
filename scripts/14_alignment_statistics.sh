#!/usr/bin/env bash

set -euo pipefail

OUTPUT="results/alignment"
BAM="$OUTPUT/DRR977229_sorted.bam"

echo "Generating alignment statistics"

samtools flagstat -@ 4 "$BAM" |
    tee "$OUTPUT/flagstat.txt"

echo "Generating chromosome-level mapping statistics"

samtools idxstats "$BAM" |
    tee "$OUTPUT/idxstats.txt"

echo "Generating detailed alignment statistics"

samtools stats -@ 4 "$BAM" \
    > "$OUTPUT/alignment_stats.txt"

echo "Calculating genome coverage"

samtools coverage "$BAM" |
    tee "$OUTPUT/coverage.txt"

echo "Alignment statistics completed"
