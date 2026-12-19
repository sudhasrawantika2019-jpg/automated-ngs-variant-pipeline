#!/usr/bin/env bash
set -euo pipefail

SNPEFF_HOME="${SNPEFF_HOME:-$HOME/tools/snpEff}"
GENOME="yeast_R64_RefSeq"
DB="$SNPEFF_HOME/data/$GENOME"
CONFIG="$SNPEFF_HOME/snpEff.config"

BASE="https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/146/045/GCF_000146045.2_R64"

mkdir -p data/reference

echo "Acquiring reference validation sequences"

if [[ ! -s data/reference/yeast_cds.fna.gz ]]; then
    curl -fL --retry 3 \
        "$BASE/GCF_000146045.2_R64_cds_from_genomic.fna.gz" \
        -o data/reference/yeast_cds.fna.gz
fi

if [[ ! -s data/reference/yeast_protein.faa.gz ]]; then
    curl -fL --retry 3 \
        "$BASE/GCF_000146045.2_R64_protein.faa.gz" \
        -o data/reference/yeast_protein.faa.gz
fi

gzip -t data/reference/yeast_cds.fna.gz
gzip -t data/reference/yeast_protein.faa.gz

echo "Preparing custom database"

bash scripts/20_prepare_snpeff_database.sh

python3 scripts/22_normalize_gff_identifiers.py

python3 scripts/23_prepare_validation_sequences.py

echo "Installing corrected database inputs"

cp data/reference/yeast_annotation_snpeff.gff "$DB/genes.gff"
cp data/reference/snpeff_cds.fa "$DB/cds.fa"
cp data/reference/snpeff_protein.fa "$DB/protein.fa"

if ! grep -Fq "$GENOME.NC_001224.1.codonTable" "$CONFIG"; then
    printf '\n%s.NC_001224.1.codonTable : Yeast_Mitochondrial\n' \
        "$GENOME" >> "$CONFIG"
fi

echo "Building validated annotation database"

rm -f "$DB/snpEffectPredictor.bin"

bash scripts/21_build_snpeff_database.sh

echo "Database preparation workflow completed"
