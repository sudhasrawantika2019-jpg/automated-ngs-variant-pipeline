# SRA Normalized Data Acquisition

## Dataset
Run accession: DRR977229
Format: SRA Normalized
Source: NCBI public AWS archive
Downloaded file size: 463 MB

## Motivation
Preliminary FastQC revealed uniform Q30 scores,
suggesting simplified sequencing quality scores.

## Challenges
- ENA returned no downloadable file links.
- Initial archive download timed out at 35%.
- A second download attempt also timed out.

## Solution
Implemented resumable downloads using curl -C -
with retry handling.

## Outcome
Successfully completed the normalized archive
download without restarting from zero.

## Pending Validation
Archive integrity, paired-end extraction and
base-quality variation remain to be verified.
