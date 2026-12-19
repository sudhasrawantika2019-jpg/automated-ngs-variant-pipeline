#!/usr/bin/env bash

set -euo pipefail

R1="data/trimmed/DRR977229_R1_paired.fastq.gz"
R2="data/trimmed/DRR977229_R2_paired.fastq.gz"

OUTPUT="results/qc/trimmed"

mkdir -p "$OUTPUT"

echo "Starting post-trimming quality assessment"

fastqc "$R1" "$R2" \
    --outdir "$OUTPUT" \
    --threads 2

echo "Post-trimming FastQC completed"
