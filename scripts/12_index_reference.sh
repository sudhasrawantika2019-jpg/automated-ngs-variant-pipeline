#!/usr/bin/env bash

set -euo pipefail

REFERENCE="data/reference/yeast_reference.fasta"
LOG="results/alignment"

mkdir -p "$LOG"

test -s "$REFERENCE"

echo "Starting BWA reference indexing"

bwa index "$REFERENCE" \
    2>&1 | tee "$LOG/bwa_indexing.txt"

echo "Generating SAMtools FASTA index"

samtools faidx "$REFERENCE"

echo "Reference indexing completed"

ls -lh "${REFERENCE}".*
