# Downstream Variant Analysis and Visualization

## Objective

Develop a reproducible Python-based workflow for
analyzing functionally annotated genomic variants
in Saccharomyces cerevisiae.

## Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Git and GitHub

## Analysis Workflow

1. Parse the SnpEff-annotated VCF.
2. Extract structured functional annotations.
3. Classify variants by their highest predicted impact.
4. Assess transcript annotation warnings.
5. Identify HIGH-impact candidate genes.
6. Calculate chromosome-wise variant density.
7. Generate reproducible scientific visualizations.

## Variant Summary

| Metric | Result |
|---|---:|
| Filtered variants | 294 |
| SNPs | 223 |
| INDELs | 71 |
| Functional annotation entries | 1580 |
| Nuclear chromosomes analyzed | 16 |
| Overall variants per Mb | 24.36 |

## Functional Impact Classification

Each unique variant was classified according to
its highest predicted SnpEff impact.

| Impact | Variants | Percentage |
|---|---:|---:|
| HIGH | 12 | 4.08% |
| MODERATE | 77 | 26.19% |
| LOW | 85 | 28.91% |
| MODIFIER | 120 | 40.82% |

## HIGH-Impact Candidate Analysis

Twelve HIGH-impact variants were identified across
nine distinct annotated genes.

All twelve involved predicted frameshift consequences.

Six variants had no warnings in their HIGH-impact
annotations, while six had transcript-related warnings.

Candidate genes without HIGH-impact annotation warnings
included PTK1, RDH54, HSM3, YCR024C-B and YHR007C-A.

These predictions represent candidates for further
investigation rather than experimentally validated
functional alterations.

## Chromosome-Level Analysis

Chromosome I contained the largest number of variants:

- Total variants: 72
- SNPs: 67
- INDELs: 5
- Variant density: 312.75 variants per Mb

Chromosome II contained five HIGH-impact variants,
the highest count among the nuclear chromosomes.

The elevated variant density on chromosome I requires
further investigation and does not establish a mutation
hotspot.

## Scientific Visualizations

Six figures were generated using Matplotlib.

### Variant Types

![Variant types](../figures/01_variant_types.png)

### Functional Impacts

![Functional impacts](../figures/02_functional_impacts.png)

### Chromosome Distribution

![Chromosome distribution](../figures/03_chromosome_distribution.png)

### Variant Density

![Variant density](../figures/04_variant_density.png)

### Annotation Warnings

![Annotation warnings](../figures/05_annotation_warnings.png)

### HIGH-Impact Candidate Genes

![Candidate genes](../figures/06_high_impact_genes.png)

## Reproducibility

Analysis scripts are available in the scripts directory.
Structured results are stored in results/analysis.
Figures are exported in PNG and SVG formats.

Run the analysis from the repository root:

    python scripts/26_parse_annotated_vcf.py
    python scripts/27_analyze_variant_impacts.py
    python scripts/28_identify_high_impact_variants.py
    python scripts/29_chromosome_analysis.py
    python scripts/30_generate_figures.py

The annotated VCF, reference FASTA index and installed
Python dependencies are required.

## Limitations

- Sample ploidy remains unconfirmed.
- Variant calling used an exploratory diploid model.
- Persistent sequencing tile quality abnormalities
  may influence variant detection.
- Transcript annotation warnings affect interpretation.
- Nearby variants may have combined effects that differ
  from independently predicted consequences.
- Variant density uses total chromosome length rather
  than callable genomic regions.
- Reference-relative variants cannot be attributed to
  the experimental knockout without appropriate controls.
- Functional predictions require experimental validation.

## Conclusion

The downstream workflow transforms annotated VCF records
into structured analytical tables, candidate gene
summaries and reproducible scientific visualizations.

