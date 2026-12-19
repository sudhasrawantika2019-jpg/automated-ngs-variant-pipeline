#!/usr/bin/env bash
set -euo pipefail

SNPEFF_HOME="${SNPEFF_HOME:-$HOME/tools/snpEff}"
GENOME="yeast_R64_RefSeq"
CONFIG="$SNPEFF_HOME/snpEff.config"
DATA="$SNPEFF_HOME/data"
DB="$DATA/$GENOME"
OUTPUT="results/annotation"

mkdir -p "$OUTPUT"

test -s "$DB/sequences.fa"
test -s "$DB/genes.gff"

echo "Building custom SnpEff database"

java -Xmx4g -jar "$SNPEFF_HOME/snpEff.jar" \
    build \
    -c "$CONFIG" \
    -dataDir "$DATA" \
    -gff3 \
    -v \
    "$GENOME" \
    2>&1 | tee "$OUTPUT/snpeff_build.log"

echo "Checking generated database"

test -s "$DB/snpEffectPredictor.bin"

ls -lh "$DB/snpEffectPredictor.bin"

echo "SnpEff database construction completed"
