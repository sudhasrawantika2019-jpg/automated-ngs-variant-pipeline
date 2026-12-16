#!/usr/bin/env bash

set -euo pipefail

INPUT="data/raw/DRR977229_normalized.sra"
OUTPUT="results/validation"

mkdir -p "$OUTPUT"

echo "Validating SRA Normalized archive"

vdb-validate "$INPUT" 2>&1 | tee "$OUTPUT/sra_validation.txt"

echo "SRA archive validation completed successfully"
