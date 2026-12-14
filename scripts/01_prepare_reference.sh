#!/usr/bin/env bash

set -euo pipefail

# Organism: Saccharomyces cerevisiae
# Reference strain: S288C
# NCBI RefSeq accession: GCF_000146045.2
# Assembly: R64

SOURCE="data/reference/ncbi_dataset/data/GCF_000146045.2"

# Prepare reference genome
cp "$SOURCE/GCF_000146045.2_R64_genomic.fna" \
   data/reference/yeast_reference.fasta

# Prepare genome annotation
cp "$SOURCE/genomic.gff" \
   data/reference/yeast_annotation.gff

echo "Reference preparation completed successfully."

# Display prepared files
ls -lh data/reference/yeast_reference.fasta \
       data/reference/yeast_annotation.gff
