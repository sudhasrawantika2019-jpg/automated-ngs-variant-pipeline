#!/usr/bin/env bash
set -euo pipefail

REFERENCE="data/reference/yeast_reference.fasta"
BAM="results/alignment/DRR977229_markdup.bam"
OUTPUT="results/variants"

mkdir -p "$OUTPUT"

test -s "$REFERENCE"
test -s "$BAM"

REGIONS=$(awk '$1 != "NC_001224.1" {print $1}' \
    "${REFERENCE}.fai" | paste -sd ',' -)

echo "Starting nuclear variant calling"

bcftools mpileup \
    -f "$REFERENCE" \
    -r "$REGIONS" \
    -q 20 \
    -Q 20 \
    -d 1000 \
    -a FORMAT/DP,FORMAT/AD \
    -Ou "$BAM" \
    2> "$OUTPUT/mpileup.log" |
bcftools call \
    -m -v \
    --ploidy 2 \
    -Oz \
    -o "$OUTPUT/DRR977229_raw.vcf.gz" \
    2> "$OUTPUT/variant_calling.log"

bcftools index -t "$OUTPUT/DRR977229_raw.vcf.gz"

echo "Variant calling completed"

bcftools stats "$OUTPUT/DRR977229_raw.vcf.gz" \
    > "$OUTPUT/raw_variant_stats.txt"

grep '^SN' "$OUTPUT/raw_variant_stats.txt"
