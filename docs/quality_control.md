# Preliminary Quality Control

## Dataset
DRR977229 - Saccharomyces cerevisiae WGS

## Tool
FastQC v0.13.0

## Results
All 11 reported FastQC modules passed.

## Unexpected Observation
All reported per-base quality statistics were
exactly Q30 across all 150 base positions.

## Investigation
The uniform quality profile is consistent with
simplified SRA Lite quality scores.

The exact download format remains unconfirmed.

## Scientific Limitation
Uniform quality scores may mask original
sequencing quality variation and influence
variant confidence estimates.

## Next Action
Investigate availability of full-quality reads
for the same accession before variant calling.

## Reference
https://www.ncbi.nlm.nih.gov/sra/docs/sra-data-formats/

## Normalized Paired-End Read Validation

- Total read pairs: 4,481,382
- Mismatched headers: 0
- Invalid records detected: 0
- Validation status: PASSED

Preliminary inspection confirmed variable
Phred quality scores in both R1 and R2.

Normalized reads will be used for downstream
quality assessment and variant analysis.

## Normalized Paired-End FastQC Assessment

Dataset: DRR977229
Tool: FastQC v0.13.0

### Summary

| Metric | R1 | R2 |
|---|---|---|
| Total reads | 4,481,382 | 4,481,382 |
| Read length | 150 bp | 150 bp |
| Passed modules | 10 | 9 |
| Warning modules | 0 | 1 |
| Failed modules | 1 | 1 |

Both files passed per-base sequence quality,
per-sequence quality, duplication and adapter
content assessments.

### Observed Quality Abnormalities

- Both R1 and R2 failed per-tile sequence quality.
- R1 tiles 2354 and 2355 exhibited quality
  deviations of approximately -36.81 Phred points
  at base position 9.
- Tile 2398 showed substantial quality deterioration
  toward the read ends in both R1 and R2.
- R2 contained an overrepresented poly-G sequence
  reported 4,688 times, approximately 0.105% of reads.
- FastQC reported no matching contaminant source.

### Preprocessing Decision

Normalized paired-end reads will provisionally
be retained without blanket trimming.

Alignment quality, mapping rates and coverage
will be evaluated before deciding whether targeted
filtering or trimming is necessary.

The cause and read-level prevalence of the
tile-quality abnormalities remain unconfirmed.


## Paired-End Quality Trimming

Tool: Trimmomatic v0.42
Dataset: DRR977229

### Trimming Parameters

- LEADING:3
- TRAILING:3
- SLIDINGWINDOW:4:20
- MINLEN:50
- Quality encoding: Phred+33
- Threads: 4

### Trimming Results

| Category | Count | Percentage |
|---|---:|---:|
| Input read pairs | 4481382 | 100% |
| Both surviving | 4272633 | 95.34% |
| Forward only surviving | 119521 | 2.67% |
| Reverse only surviving | 47938 | 1.07% |
| Both dropped | 41290 | 0.92% |

Total individual reads retained: 8712725
Individual read retention: 97.21%

### Interpretation

The initial decision to retain untrimmed reads
was revised to evaluate controlled quality trimming
following the observed per-tile quality deficits.

Trimmomatic successfully retained 95.34% of
complete read pairs.

Adapter clipping was not performed because
both initial adapter-content assessments passed.

Original normalized reads and surviving unpaired
reads are preserved locally.

Post-trimming FastQC will assess whether
the preprocessing improved sequence quality
and reduced the observed abnormalities.


## Post-Trimming Quality Assessment

Tool: FastQC v0.13.0

| Module | R1 before | R1 after | R2 before | R2 after |
|---|---|---|---|---|
| Per-base quality | PASS | PASS | PASS | PASS |
| Per-tile quality | FAIL | FAIL | FAIL | FAIL |
| Length distribution | PASS | WARN | PASS | WARN |
| Overrepresented sequences | PASS | PASS | WARN | PASS |
| Adapter content | PASS | PASS | PASS | PASS |

### Interpretation

The R2 overrepresented sequence warning was
resolved following quality trimming.

Variable read lengths are expected after trimming.

Per-tile quality failures persist in both mates
and remain a documented sequencing limitation.

Trimming retained 95.34% of complete read pairs.
Further aggressive trimming is not currently planned.

Alignment statistics and coverage will be evaluated
before deciding whether additional filtering is needed.


## Consolidated MultiQC Report

Tool: MultiQC v1.35

Successfully aggregated:
- Two normalized pre-trimming FastQC reports.
- Two post-trimming FastQC reports.
- One Trimmomatic execution log.

Report:
results/qc/multiqc/multiqc_report.html

The consolidated report enables comparison of
sequencing quality before and after preprocessing.

The original combined FASTQ report with uniform
Q30 scores was excluded from this comparison.

Persistent per-tile quality failures remain
a documented limitation of the sequencing dataset.

