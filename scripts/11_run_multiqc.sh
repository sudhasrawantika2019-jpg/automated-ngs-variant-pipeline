#!/usr/bin/env bash

set -euo pipefail

OUTPUT="results/qc/multiqc"

mkdir -p "$OUTPUT"

echo "Generating comparative MultiQC report"

multiqc \
    results/qc/normalized \
    results/qc/trimmed \
    results/trimming \
    --outdir "$OUTPUT" \
    --filename multiqc_report.html \
    --title "NGS Variant Pipeline - Quality Assessment" \
    --force

echo "MultiQC analysis completed"
