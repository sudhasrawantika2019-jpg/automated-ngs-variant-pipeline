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

## Final automated workflow validation

All 11 Nextflow processes completed successfully.

The resumed workflow recovered all 11 tasks from
the execution cache in 958 milliseconds. This is
a cache recovery measurement, not a fresh pipeline
runtime benchmark.

### Downstream functional impact comparison

| Impact | Manual | Nextflow |
|---|---:|---:|
| HIGH | 12 | 12 |
| MODERATE | 77 | 77 |
| LOW | 85 | 85 |
| MODIFIER | 120 | 120 |
| Total | 294 | 294 |

The aggregate functional impact distributions were
identical. However, 293 of 294 variant identities
were shared between the two workflows.

The two discordant variant identities were associated
with read depths crossing the minimum DP=10 threshold.
The upstream cause of the depth differences remains
unconfirmed.

Both workflows generated six scientific figures
in PNG and SVG formats.

### Continuous integration

Four regression tests passed locally and through
GitHub Actions.

Successful GitHub Actions run: 50624360104.

CI validates committed scientific outputs, Bash
and Python syntax, and essential repository files.
It does not execute the complete sequencing workflow.

### Runtime environment

- Nextflow: 26.10.8
- Java: OpenJDK 25.0.5.1
- MultiQC: 1.35
- Execution environment: macOS ARM64
