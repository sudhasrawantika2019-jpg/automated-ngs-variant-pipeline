#!/usr/bin/env bash
set -euo pipefail

SNPEFF_HOME="${SNPEFF_HOME:-$HOME/tools/snpEff}"
GENOME="yeast_R64_RefSeq"
DB="$SNPEFF_HOME/data/$GENOME"
CONFIG="$SNPEFF_HOME/snpEff.config"

REFERENCE="data/reference/yeast_reference.fasta"
ANNOTATION="data/reference/yeast_annotation.gff"

test -s "$REFERENCE"
test -s "$ANNOTATION"
test -s "$SNPEFF_HOME/snpEff.jar"

mkdir -p "$DB"

echo "Preparing reference sequences"
cp "$REFERENCE" "$DB/sequences.fa"

echo "Preparing GFF3 annotation"
cp "$ANNOTATION" "$DB/genes.gff"

echo "Registering custom genome"

if ! grep -q "^${GENOME}\.genome[[:space:]]*:" "$CONFIG"; then
    printf '\n%s.genome : Saccharomyces cerevisiae R64 RefSeq\n' \
        "$GENOME" >> "$CONFIG"
fi

echo "Custom database input preparation completed"

ls -lh "$DB"
