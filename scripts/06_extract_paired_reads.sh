#!/usr/bin/env bash

set -euo pipefail

INPUT="data/raw/DRR977229_normalized.sra"
OUTPUT="data/raw/normalized"
TEMP="data/raw/sra_temp"

mkdir -p "$OUTPUT" "$TEMP"

echo "Extracting paired-end sequencing reads"

fasterq-dump "$INPUT" \
    --split-files \
    --threads 4 \
    --outdir "$OUTPUT" \
    --temp "$TEMP" \
    --progress

echo "FASTQ extraction completed"

ls -lh "$OUTPUT"
