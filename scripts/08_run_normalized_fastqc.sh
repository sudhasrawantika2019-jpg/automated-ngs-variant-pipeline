#!/usr/bin/env bash

set -euo pipefail

R1="data/raw/normalized/DRR977229_normalized_1.fastq"
R2="data/raw/normalized/DRR977229_normalized_2.fastq"
OUTPUT="results/qc/normalized"

mkdir -p "$OUTPUT"

echo "Starting normalized paired-end quality assessment"

fastqc "$R1" "$R2" \
    --outdir "$OUTPUT" \
    --threads 2

echo "Normalized FastQC analysis completed"
