# Project Development Log

## Milestone 1: Computational Environment Setup

### Date
14 December 2026

### Completed Tasks

- Configured a macOS ARM64 computational environment.
- Installed Homebrew for software management.
- Configured Git and GitHub CLI.
- Created and cloned a public GitHub repository.
- Installed FastQC, BWA, SAMtools, BCFtools and BEDTools.
- Organized the project directory structure.
- Recorded installed software versions.
- Configured Git to exclude large genomic datasets
  and intermediate alignment files.

### Outcome

Established the local computational environment
for developing an NGS variant calling pipeline.

## Milestone 2: Reference Genome Acquisition

### Date
14 December 2026

### Organism
Saccharomyces cerevisiae

### Reference Information

- Strain: S288C
- Assembly: R64
- RefSeq accession: GCF_000146045.2
- Source: NCBI RefSeq

### Completed Tasks

- Downloaded the reference genome package from NCBI.
- Obtained the reference genome in FASTA format.
- Obtained genome annotation in GFF format.
- Extracted and inspected the downloaded package.
- Confirmed the reference assembly accession.

### Reference Source

https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_000146045.2/

### Current Status

Reference genome and annotation files acquired.
Reference preparation and sequencing data
acquisition are the next steps.

## Milestone 3: Reference Genome Preparation

### Date
14 December 2026

### Implementation
Executed scripts/01_prepare_reference.sh successfully.

### Results
- Prepared reference genome in FASTA format (12 MB).
- Prepared genome annotation in GFF format (12 MB).
- Standardized filenames for downstream analysis.
- Used Bash scripting and strict error handling.

### Current Status
Reference preparation completed successfully.

### Next Step
Acquire public whole-genome sequencing reads.
