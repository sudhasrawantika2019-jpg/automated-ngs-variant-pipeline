# Reference Alignment and BAM Processing

## Dataset

- Organism: Saccharomyces cerevisiae
- Run accession: DRR977229
- Sample: YPL164C-8
- Reference assembly: GCF_000146045.2
- Input read pairs: 4,272,633

## Tools

- BWA-MEM: 0.7.19-r1273
- SAMtools: 1.25

## Reference Indexing

BWA and SAMtools reference indexes were
successfully generated.

BWA indexing runtime: 2.442 seconds.

## Alignment Results

| Metric | Result |
|---|---:|
| BWA runtime (seconds) | 83.392 |
| Primary reads | 8545266 |
| Primary mapped reads | 8389099 |
| Mapping rate | 98.17% |
| Properly paired reads | 8354250 |
| Properly paired percentage | 97.76% |
| Unmapped reads | 156167 |
| Supplementary alignments | 1869 |
| MAPQ zero reads | 889903 |
| Mean read length | 148 bp |
| Mean base quality | 39.2 |
| Mean insert size | 353.2 bp |
| Insert size SD | 75.5 bp |
| Reference mismatch rate | 0.224% |

## Genome Coverage

- All 17 reference sequences received coverage.
- Nuclear chromosome coverage: 98.47-100%.
- Typical nuclear sequencing depth: approximately 95x.
- Chromosome XII mean depth: 176.28x.
- Chromosome XII mean mapping quality: 31.6.
- Mitochondrial mean depth: 193.60x.

Elevated chromosome XII depth may be associated
with repetitive ribosomal DNA regions.

Elevated mitochondrial depth may reflect
mitochondrial genome copy number.

These explanations remain hypotheses requiring
further investigation.

## Duplicate Marking

SAMtools collate, fixmate, sort and markdup
were used to prepare the BAM for variant calling.

| Metric | Result |
|---|---:|
| Primary reads | 8545266 |
| Duplicate-marked reads | 1790179 |
| Primary duplicate rate | 20.95% |
| Duplicate rate among mapped primary reads | 21.34% |
| Nonduplicate mapped primary reads | 6598920 |
| Estimated library size | 8374098 |

Duplicates were flagged rather than removed.

Original and duplicate-marked BAM files
are preserved locally.

## Limitations

- Persistent per-tile sequencing quality failures.
- Approximately 10.61% of mapped primary reads
  have MAPQ zero.
- Duplicate flags do not establish PCR origin.
- Optical duplicate detection was not enabled.
- Sample ploidy and parental strain remain unconfirmed.

Mapping quality and base quality thresholds
will be considered during variant calling.

