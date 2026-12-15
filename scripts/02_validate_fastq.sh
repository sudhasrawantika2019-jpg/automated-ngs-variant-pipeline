#!/usr/bin/env bash

set -euo pipefail

FASTQ="data/raw/DRR977229.fastq.gz"

# Verify compression integrity
gzip -t "$FASTQ"
echo "FASTQ compression integrity verified"

# Calculate sequencing read counts
gzip -dc "$FASTQ" | awk 'END {
    print "Total FASTQ lines:", NR
    print "Total reads:", NR/4
    print "Expected read pairs:", NR/8
}'
