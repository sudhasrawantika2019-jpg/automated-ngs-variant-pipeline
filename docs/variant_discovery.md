# Nuclear Variant Discovery and Filtering

## Dataset

- Organism: Saccharomyces cerevisiae
- Run accession: DRR977229
- Sample: YPL164C-8
- Reference assembly: GCF_000146045.2
- Variant caller: BCFtools 1.25

## Variant Discovery Results

| Stage | SNPs | INDELs | Total |
|---|---:|---:|---:|
| Raw | 346 | 943 | 1289 |
| Normalized | 347 | 977 | 1324 |
| Basic filtered | 282 | 571 | 853 |
| Stringent filtered | 223 | 71 | 294 |

## Raw Genotype Distribution

- Heterozygous 0/1: 1031
- Homozygous alternative 1/1: 223
- Multiallelic genotype 1/2: 35

## Allele Balance Assessment

- Mean heterozygous ALT fraction: 0.2287
- ALT fraction below 0.20: 576
- ALT fraction 0.20 to below 0.30: 307
- ALT fraction 0.30 to 0.70: 131
- ALT fraction above 0.70: 17

## Normalization

- Multiallelic records split: 35
- Records realigned: 965
- Reference mismatch removals: 0
- Records skipped: 0

## Filtering Strategy

Basic filtering:
- QUAL >= 30
- Sample depth >= 10

Stringent filtering:
- Originally biallelic records only
- QUAL >= 30
- Sample depth >= 10
- Alternative allele depth >= 5
- Heterozygous ALT fraction: 0.30-0.70
- Homozygous ALT fraction >= 0.90

Stringent records were subsequently normalized.

## Scientific Interpretation

The raw variant set was dominated by INDELs.
After stringent filtering, SNPs became the
predominant variant category.

The stringent set contains 294 candidate records,
including 223 SNPs and 71 INDELs.

## Limitations

- Sample ploidy remains unconfirmed.
- Diploid calling was an exploratory assumption.
- Filtering thresholds are heuristic.
- Excluded variants are not necessarily false positives.
- Originally multiallelic records were excluded
  from the stringent set.
- Mitochondrial variants were not analyzed.
- Parental strain and matched controls are unconfirmed.
- Variants cannot be attributed directly to the knockout.
- Experimental validation has not been performed.

All raw and processed VCF files are retained.
