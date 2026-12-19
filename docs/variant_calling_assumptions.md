# Variant Calling Assumptions

- Organism: Saccharomyces cerevisiae
- Run accession: DRR977229
- Sample: YPL164C-8
- Reference: GCF_000146045.2
- Variant caller: BCFtools 1.25
- Nuclear ploidy: Provisionally diploid
- Exact sample ploidy: Unconfirmed
- Parental strain: Unconfirmed

## Calling Parameters

- Minimum mapping quality: 20
- Minimum base quality: 20
- Maximum pileup depth per input BAM: 1000
- Duplicate-marked reads excluded
- Nuclear chromosomes only
- Multiallelic variant calling

## Limitations

Diploid calling is an exploratory assumption.
Allele frequency distributions will be examined
to assess its consistency with the data.

Variants represent differences from the S288C
reference and cannot automatically be attributed
to the YPL164C knockout.

Mitochondrial variants require separate analysis.
