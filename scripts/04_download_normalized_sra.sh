#!/usr/bin/env bash

set -euo pipefail

URL="https://sra-pub-run-odp.s3.amazonaws.com/sra/DRR977229/DRR977229"
OUTPUT="data/raw/DRR977229_normalized.sra"

mkdir -p data/raw

echo "Downloading or resuming SRA Normalized dataset"

curl -fL -C - \
    --retry 5 \
    --retry-delay 10 \
    --connect-timeout 30 \
    "$URL" -o "$OUTPUT"

echo "Download completed"
ls -lh "$OUTPUT"
