# Functional Variant Annotation

## Dataset and methodology

- Organism: Saccharomyces cerevisiae
- Sequencing run: DRR977229
- Reference: S288C R64, GCF_000146045.2
- Annotation tool: SnpEff 5.4c
- Database: yeast_R64_RefSeq
- Input: Stringent filtered VCF

## Custom database validation

The original database build exhibited a 51.61% coding
transcript error rate.

GFF identifier normalization and preparation of independent
RefSeq CDS and protein validation sequences reduced this
error rate to 5.51%.

CDS and protein sequence agreement was 99.22% among
6,021 compared sequences.

The yeast mitochondrial codon table was configured correctly.

Residual limitations include 349 coding transcript models
with errors, 47 mismatches in each sequence comparison,
and 12 unresolved transcript parsing warnings.

## Annotation verification

- Input variants: 294
- Output variants: 294
- SNPs: 223
- INDELs: 71
- Variants containing ANN information: 294
- Missing annotations: 0
- Variant coordinate and allele preservation: PASSED

Case-normalized comparison confirmed that chromosome,
position, reference and alternate alleles were preserved.

## Functional impact distribution

| Impact | Annotation entries |
|---|---:|
| HIGH | 12 |
| MODERATE | 84 |
| LOW | 89 |
| MODIFIER | 1395 |
| Total | 1580 |

## Predicted consequences

| Consequence | Annotation entries |
|---|---:|
| Upstream gene variant | 661 |
| Downstream gene variant | 614 |
| Intergenic region | 118 |
| Synonymous variant | 88 |
| Missense variant | 84 |
| Frameshift variant | 11 |
| Stop retained variant | 1 |
| Noncoding transcript exon variant | 1 |
| Intron variant | 1 |
| Frameshift, stop lost and splice region | 1 |

## Interpretation

Most annotation entries were classified as MODIFIER,
predominantly upstream and downstream gene variants.

Missense and frameshift annotations provide candidates
for further investigation of predicted protein changes.

A single variant may produce multiple annotation entries.
Therefore, annotation counts must not be interpreted as
unique variant counts.

## Limitations

- Residual transcript model errors and annotation warnings.
- Predicted consequences are not experimentally validated.
- Sample ploidy and parental strain remain unconfirmed.
- Mitochondrial variants were excluded from variant calling.
- Dedicated regulatory and motif annotations were unavailable.
- No matched parental or experimental control was analyzed.
- Variants cannot be attributed specifically to the knockout.

Downstream analysis will calculate unique variant-level
impact distributions and flag warning-associated annotations.
