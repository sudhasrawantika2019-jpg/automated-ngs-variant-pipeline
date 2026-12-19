#!/usr/bin/env bash
set -euo pipefail

REFERENCE="data/reference/yeast_reference.fasta"
OUTPUT="results/variants"
INPUT="$OUTPUT/DRR977229_raw.vcf.gz"
NORMALIZED="$OUTPUT/DRR977229_normalized.vcf.gz"

echo "Normalizing variant records"

bcftools norm \
    -f "$REFERENCE" \
    --check-ref e \
    -m -any \
    --keep-sum AD \
    -Oz \
    -o "$NORMALIZED" \
    "$INPUT" \
    2> "$OUTPUT/normalization.log"

bcftools index -t "$NORMALIZED"

echo "Generating normalized variant statistics"

bcftools stats "$NORMALIZED" \
    > "$OUTPUT/normalized_variant_stats.txt"

grep '^SN' "$OUTPUT/normalized_variant_stats.txt"

echo "Variant normalization completed"
