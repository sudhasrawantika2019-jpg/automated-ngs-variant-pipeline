#!/usr/bin/env bash

set -euo pipefail

REFERENCE="data/reference/yeast_reference.fasta"

R1="data/trimmed/DRR977229_R1_paired.fastq.gz"
R2="data/trimmed/DRR977229_R2_paired.fastq.gz"

OUTPUT="results/alignment"

mkdir -p "$OUTPUT"

echo "Starting paired-end BWA-MEM alignment"

bwa mem \
    -t 4 \
    -R '@RG\tID:DRR977229\tSM:YPL164C-8\tPL:ILLUMINA\tLB:DRR977229' \
    "$REFERENCE" \
    "$R1" "$R2" \
    2> "$OUTPUT/bwa_alignment.log" |
samtools sort \
    -@ 2 \
    -m 512M \
    -o "$OUTPUT/DRR977229_sorted.bam" -

echo "Validating BAM file"

samtools quickcheck -v "$OUTPUT/DRR977229_sorted.bam"

echo "Indexing sorted BAM file"

samtools index "$OUTPUT/DRR977229_sorted.bam"

echo "Genome alignment completed"

ls -lh "$OUTPUT/DRR977229_sorted.bam"*
