#!/usr/bin/env bash
set -euo pipefail

OUTPUT="results/variants"
REFERENCE="data/reference/yeast_reference.fasta"
RAW="$OUTPUT/DRR977229_raw.vcf.gz"
INPUT="$OUTPUT/DRR977229_normalized.vcf.gz"
BASIC="$OUTPUT/DRR977229_basic_filtered.vcf.gz"
FINAL="$OUTPUT/DRR977229_stringent_filtered.vcf.gz"

echo "Applying basic quality and depth filters"

bcftools view \
    -i 'QUAL>=30 && FMT/DP>=10' \
    -Oz -o "$BASIC" "$INPUT"

bcftools index -t "$BASIC"

echo "Applying stringent genotype-specific filters"

bcftools view -m2 -M2 -Ou "$RAW" |
bcftools view \
    -i 'QUAL>=30 && FMT/DP>=10 && FMT/AD[0:1]>=5 && ((GT="het" && FMT/AD[0:1]/(FMT/AD[0:0]+FMT/AD[0:1])>=0.30 && FMT/AD[0:1]/(FMT/AD[0:0]+FMT/AD[0:1])<=0.70) || (GT="AA" && FMT/AD[0:1]/(FMT/AD[0:0]+FMT/AD[0:1])>=0.90))' \
    -Ou |
bcftools norm \
    -f "$REFERENCE" \
    --check-ref e \
    -Oz -o "$FINAL" \
    2> "$OUTPUT/stringent_normalization.log"

bcftools index -t "$FINAL"

echo "Generating filtered variant statistics"

bcftools stats "$BASIC" \
    > "$OUTPUT/basic_filtered_stats.txt"

bcftools stats "$FINAL" \
    > "$OUTPUT/stringent_filtered_stats.txt"

echo "BASIC FILTERING RESULTS"
grep '^SN' "$OUTPUT/basic_filtered_stats.txt"

echo "STRINGENT FILTERING RESULTS"
grep '^SN' "$OUTPUT/stringent_filtered_stats.txt"

echo "Variant filtering completed"
