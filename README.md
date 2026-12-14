# Automated NGS Variant Calling and Annotation Pipeline

## Project Overview
This project aims to develop a reproducible, end-to-end bioinformatics pipeline for processing next-generation sequencing (NGS) data, identifying genetic variants and predicting their functional consequences.

## Objectives
- Perform quality control of raw sequencing reads.
- Align reads to a reference genome.
- Process and index alignment files.
- Identify and filter SNPs and INDELs.
- Perform functional variant annotation.
- Analyze and visualize genomic variants using Python.
- Automate the workflow using Nextflow.

## Proposed Workflow
FASTQ → Quality Control → Read Alignment → BAM Processing → Variant Calling → Filtering → Annotation → Visualization

## Planned Tools and Technologies
- FastQC and MultiQC
- BWA
- SAMtools and BCFtools
- BEDTools
- SnpEff
- Python, Pandas and Matplotlib
- Bash and Nextflow
- Git and GitHub

## Project Status
Under development — Day 1: Repository and environment setup.

## Author
**Sudha Srawantika**

M.Sc. Biotechnology and Bioinformatics

Institute of Bioinformatics and Applied Biotechnology (IBAB)

## Disclaimer
This project is intended for educational and research purposes and is not a clinically validated diagnostic pipeline.
