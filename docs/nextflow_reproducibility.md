# Nextflow Pipeline Reproducibility Assessment

## Manual versus automated execution

| Metric | Manual | Nextflow |
|---|---:|---:|
| Input read pairs | 4481382 | 4481382 |
| Retained read pairs | 4272633 | 4272633 |
| Primary mapped reads | 8389099 | 8389099 |
| Properly paired reads | 8354250 | 8354268 |
| Primary duplicates | 1790179 | 1790177 |
| Raw variants | 1289 | 1288 |
| Normalized variants | 1324 | 1323 |
| Basic filtered variants | 853 | 853 |
| Stringent filtered variants | 294 | 294 |
| SNPs | 223 | 223 |
| INDELs | 71 | 71 |
| Annotated variants | 294 | 294 |

## Variant identity concordance

- Shared variants: 293
- Manual-only filtered variants: 1
- Nextflow-only filtered variants: 1
- Shared fraction of each callset: 99.66%
- Jaccard similarity: 99.32%

## Investigation of discordant variants

Both discordant SNPs were present in both raw callsets.

| Position | REF | ALT | Manual DP | Nextflow DP |
|---|---|---|---:|---:|
| NC_001133.9:26412 | G | C | 10 | 9 |
| NC_001133.9:205519 | C | A | 9 | 10 |

Both variants had genotype 1/1 and an alternate
allele fraction of 100% in both executions.

The observed discordance resulted from crossing
the minimum depth threshold of DP >= 10.

## Interpretation and limitations

The automated workflow demonstrated high variant
identity concordance with the manual workflow,
but not exact equivalence.

Different alignment threading and batching settings
may contribute to upstream alignment differences.
The exact origin of the depth differences has not
been independently established.

Filtering thresholds were retained without adjustment.

Sample ploidy remains unconfirmed, and diploid
variant calling is an exploratory assumption.
