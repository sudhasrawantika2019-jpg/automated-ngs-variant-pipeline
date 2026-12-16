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

