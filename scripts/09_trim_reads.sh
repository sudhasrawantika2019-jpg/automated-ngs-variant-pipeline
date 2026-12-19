#!/usr/bin/env bash

set -euo pipefail

R1="data/raw/normalized/DRR977229_normalized_1.fastq"
R2="data/raw/normalized/DRR977229_normalized_2.fastq"

OUTPUT="data/trimmed"
LOG="results/trimming"

mkdir -p "$OUTPUT" "$LOG"

echo "Starting paired-end quality trimming"

trimmomatic PE \
    -threads 4 \
    -phred33 \
    "$R1" "$R2" \
    "$OUTPUT/DRR977229_R1_paired.fastq.gz" \
    "$OUTPUT/DRR977229_R1_unpaired.fastq.gz" \
    "$OUTPUT/DRR977229_R2_paired.fastq.gz" \
    "$OUTPUT/DRR977229_R2_unpaired.fastq.gz" \
    LEADING:3 \
    TRAILING:3 \
    SLIDINGWINDOW:4:20 \
    MINLEN:50 \
    2>&1 | tee "$LOG/trimmomatic_summary.txt"

echo "Paired-end trimming completed"
