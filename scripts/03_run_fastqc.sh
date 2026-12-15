#!/usr/bin/env bash

set -euo pipefail

INPUT="data/raw/DRR977229.fastq.gz"
OUTPUT="results/qc"

mkdir -p "$OUTPUT"

echo "Starting raw sequencing quality assessment"

fastqc "$INPUT" \
    --outdir "$OUTPUT" \
    --threads 4

echo "FastQC analysis completed"
