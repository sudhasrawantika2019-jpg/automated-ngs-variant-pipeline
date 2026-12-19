#!/usr/bin/env bash
set -euo pipefail

SNPEFF_HOME="${SNPEFF_HOME:-$HOME/tools/snpEff}"
GENOME="yeast_R64_RefSeq"
CONFIG="$SNPEFF_HOME/snpEff.config"
DATA="$SNPEFF_HOME/data"

INPUT="results/variants/DRR977229_stringent_filtered.vcf.gz"
OUTPUT="results/annotation"

ANNOTATED="$OUTPUT/DRR977229_annotated.vcf.gz"

mkdir -p "$OUTPUT"

test -s "$INPUT"
test -s "$DATA/$GENOME/snpEffectPredictor.bin"

echo "Starting functional variant annotation"

java -Xmx4g -jar "$SNPEFF_HOME/snpEff.jar" \
    ann \
    -c "$CONFIG" \
    -dataDir "$DATA" \
    -noDownload \
    -v \
    -stats "$OUTPUT/snpeff_summary.html" \
    "$GENOME" "$INPUT" \
    2> "$OUTPUT/snpeff_annotation.log" |
    bgzip -c > "$ANNOTATED"

bcftools index -t "$ANNOTATED"

echo "Functional annotation completed"

ls -lh "$OUTPUT"
