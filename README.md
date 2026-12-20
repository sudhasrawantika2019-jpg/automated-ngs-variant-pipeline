# Automated NGS Variant Calling and Annotation Pipeline

[![NGS Pipeline Validation](https://github.com/sudhasrawantika2019-jpg/automated-ngs-variant-pipeline/actions/workflows/pipeline-ci.yml/badge.svg)](https://github.com/sudhasrawantika2019-jpg/automated-ngs-variant-pipeline/actions/workflows/pipeline-ci.yml)
![Nextflow](https://img.shields.io/badge/Nextflow-DSL2-23AA62)
![Python](https://img.shields.io/badge/Python-3.15-blue)
![Bash](https://img.shields.io/badge/Scripting-Bash-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

## Project Overview

An automated and modular bioinformatics pipeline for
whole-genome sequencing data processing, variant discovery,
functional annotation and downstream scientific visualization.

The project integrates established bioinformatics tools,
Bash scripting, Python and Nextflow DSL2 to demonstrate
reproducible computational genomics and workflow engineering.

## Project Highlights

- 8,962,764 sequencing reads processed.
- 30 Bash and Python analysis scripts.
- 11 automated Nextflow processes.
- 294 filtered and functionally annotated variants.
- Six scientific visualizations in PNG and SVG formats.
- 99.66% variant identity overlap between workflows.
- Four successful automated regression tests.
- GitHub Actions continuous integration.

## Dataset Information

| Attribute | Description |
|---|---|
| Organism | Saccharomyces cerevisiae |
| Sample | YPL164C-8 |
| Run accession | DRR977229 |
| BioProject | PRJDB38629 |
| Platform | Illumina HiSeq 4000 |
| Sequencing strategy | Whole-genome sequencing |
| Library layout | Paired-end |
| Read length | 150 bp |
| Input read pairs | 4,481,382 |
| Total reads | 8,962,764 |
| Reference assembly | GCF_000146045.2 (R64) |

Normalized SRA data were used to retain variable
base-quality scores.

- [Public sequencing dataset](https://www.ncbi.nlm.nih.gov/sra/DRR977229)
- [Reference genome](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_000146045.2/)

## Workflow Architecture

~~~mermaid
flowchart TD
    A[Paired-end FASTQ] --> B[Raw FastQC]
    A --> C[Trimmomatic]
    C --> D[Post-trimming FastQC]
    B --> E[MultiQC]
    C --> E
    D --> E
    R[Reference Genome] --> F[Reference Indexing]
    C --> G[BWA-MEM Alignment]
    F --> G
    G --> H[SAMtools Duplicate Marking]
    H --> I[BCFtools Variant Calling]
    F --> I
    I --> J[Variant Normalization and Filtering]
    F --> J
    J --> K[SnpEff Functional Annotation]
    S[Validated SnpEff Database] --> K
    K --> L[Python Analysis and Visualization]
    F --> L
~~~

## Technologies and Tools

| Category | Tools |
|---|---|
| Data acquisition | SRA Toolkit, curl |
| Quality control | FastQC, MultiQC |
| Read preprocessing | Trimmomatic |
| Sequence alignment | BWA-MEM |
| Alignment processing | SAMtools |
| Variant discovery | BCFtools |
| Functional annotation | SnpEff |
| Data analysis | Python, Pandas, NumPy |
| Visualization | Matplotlib |
| Workflow automation | Nextflow DSL2 |
| Scripting | Bash |
| Version control | Git, GitHub |
| Software testing | Python unittest |
| Continuous integration | GitHub Actions |

## Scientific Results

The following results summarize the original manual
workflow unless otherwise specified.

### Quality Control and Alignment

| Metric | Result |
|---|---:|
| Input read pairs | 4,481,382 |
| Surviving read pairs | 4,272,633 |
| Paired-read retention | 95.34% |
| Primary alignment mapping rate | 98.17% |
| Properly paired reads | 97.76% |
| Primary duplicate rate | 20.95% |

### Variant Discovery

| Processing stage | Variant records |
|---|---:|
| Raw variant calls | 1,289 |
| Normalized variants | 1,324 |
| Basic filtered variants | 853 |
| Stringent filtered variants | 294 |
| SNPs in stringent set | 223 |
| INDELs in stringent set | 71 |

Variant calling was performed on nuclear chromosomes
using an exploratory diploid model.

Stringent filtering incorporated variant quality,
read depth, alternate allele support and
genotype-specific allele balance.

### Functional Annotation

All 294 stringent filtered variants received
SnpEff annotations.

Variants were classified according to their highest
predicted functional impact.

| Functional impact | Variants | Percentage |
|---|---:|---:|
| HIGH | 12 | 4.08% |
| MODERATE | 77 | 26.19% |
| LOW | 85 | 28.91% |
| MODIFIER | 120 | 40.82% |
| Total | 294 | 100% |

All 12 HIGH-impact variants were INDELs.

These are computationally predicted consequences,
not experimentally validated functional effects.

## Scientific Visualizations

### Variant Type Distribution

![Variant types](figures/01_variant_types.png)

### Functional Impact Distribution

![Functional impacts](figures/02_functional_impacts.png)

### Chromosome-wise Variant Distribution

![Chromosome distribution](figures/03_chromosome_distribution.png)

### Variant Density

![Variant density](figures/04_variant_density.png)

### Annotation Warnings

![Annotation warnings](figures/05_annotation_warnings.png)

### High-impact Candidate Genes

![High-impact genes](figures/06_high_impact_genes.png)

All six figures are available in PNG and SVG formats.

## Nextflow Automation

The workflow contains 11 modular Nextflow DSL2 processes
covering quality control, preprocessing, alignment,
variant discovery, annotation and downstream analysis.

All 11 processes completed successfully on a local
macOS ARM64 execution environment.

### Reproducibility Assessment

| Metric | Manual | Nextflow |
|---|---:|---:|
| Raw variant records | 1,289 | 1,288 |
| Normalized records | 1,324 | 1,323 |
| Basic filtered records | 853 | 853 |
| Stringent filtered records | 294 | 294 |
| SNPs | 223 | 223 |
| INDELs | 71 | 71 |
| HIGH-impact variants | 12 | 12 |

- Shared variant identities: 293 of 294.
- Variant identity overlap: 99.66%.
- Jaccard similarity: 99.32%.
- Identical aggregate functional impact distributions.

The discordant variant identities were associated
with read depths crossing the minimum DP=10 threshold.
The upstream cause remains unconfirmed.

A resumed execution recovered all 11 cached tasks
in 958 milliseconds. This is a cache recovery
measurement, not a fresh pipeline runtime benchmark.

### Execution Reports

- [Execution report](results/nextflow/execution/execution_report.html)
- [Execution timeline](results/nextflow/execution/execution_timeline.html)
- [Execution trace](results/nextflow/execution/execution_trace.tsv)
- [Workflow DAG](results/nextflow/execution/workflow_dag.html)

HTML reports can be downloaded and opened locally.

## Repository Structure

~~~text
automated-ngs-variant-pipeline/
├── .github/workflows/    Continuous integration
├── data/                 Local input data
├── docs/                 Scientific documentation
├── figures/              Scientific visualizations
├── modules/              Nextflow DSL2 processes
├── results/              Selected scientific outputs
├── scripts/              Bash and Python scripts
├── tests/                Automated regression tests
├── main.nf               Nextflow workflow
├── nextflow.config       Workflow configuration
├── requirements.txt      Python dependencies
├── LICENSE
└── README.md
~~~

## Reproducing the Workflow

### 1. Clone the Repository

~~~bash
git clone https://github.com/sudhasrawantika2019-jpg/automated-ngs-variant-pipeline.git
cd automated-ngs-variant-pipeline
~~~

### 2. Prepare the Environment

Install the bioinformatics tools listed in
docs/tool_versions.txt.

The validated workflow environment includes:

- Nextflow 26.10.8
- OpenJDK 25.0.5.1
- Python 3.15.3
- MultiQC 1.35
- macOS ARM64

Create a compatible Python environment:

~~~bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
~~~

Ensure JAVA_HOME and PATH point to the compatible
Java 25 installation.

### 3. Prepare Input Data and Reference

Download and extract the NCBI reference assembly
GCF_000146045.2 with its genome annotation.

Use the reference preparation script to create
the required reference files.

Acquire normalized SRA data and extract paired-end
FASTQ files using scripts 04 through 07.

Prepare the validated custom SnpEff database
using script 24.

The workflow expects prepared inputs and the
SnpEff database at the locations defined in
nextflow.config.

Large sequencing inputs, reference files and
intermediate BAM files are excluded from Git.

### 4. Execute the Workflow

~~~bash
nextflow run main.nf
~~~

Resume an existing execution:

~~~bash
nextflow run main.nf -resume
~~~

### 5. Generate Execution Reports

~~~bash
mkdir -p results/nextflow/execution

nextflow run main.nf -resume \
    -with-report results/nextflow/execution/report.html \
    -with-timeline results/nextflow/execution/timeline.html \
    -with-trace results/nextflow/execution/trace.tsv \
    -with-dag results/nextflow/execution/dag.html
~~~

Use new report filenames if the files already exist.

## Automated Testing and Continuous Integration

Run the regression tests locally:

~~~bash
python -m unittest discover -s tests -v
~~~

All four regression tests passed locally and
through GitHub Actions.

Continuous integration validates:

- Bash script syntax.
- Python script syntax.
- Annotated VCF records.
- Functional impact distributions.
- Scientific figure availability.
- Nextflow module availability.
- Essential repository files.

CI validates committed outputs and software
structure rather than executing the full
sequencing workflow.

## Detailed Documentation

- [Tool versions](docs/tool_versions.txt)
- [Quality control](docs/quality_control.md)
- [Alignment analysis](docs/alignment_analysis.md)
- [Variant calling assumptions](docs/variant_calling_assumptions.md)
- [Variant discovery](docs/variant_discovery.md)
- [Functional annotation](docs/functional_annotation.md)
- [Python analysis](docs/python_analysis.md)
- [Nextflow reproducibility](docs/nextflow_reproducibility.md)

## Scientific Limitations

- Sample ploidy remains unconfirmed.
- Diploid variant calling is an exploratory assumption.
- Persistent per-tile quality abnormalities require
  further investigation.
- Mitochondrial variants were excluded from variant calling.
- SnpEff database validation and transcript-level warnings
  limit interpretation of some predicted consequences.
- Variant density is normalized by chromosome length,
  not callable genomic sequence.
- Predicted functional effects require independent validation.
- No causal relationship between the gene knockout and
  observed variants can be established without controls.
- The workflow is configured for the selected yeast
  dataset and reference assembly.
- Independent fresh-install reproducibility has not
  yet been established.

This is a research and educational bioinformatics
project, not a clinically validated diagnostic pipeline.

## Author

**Sudha Srawantika**

M.Sc. Biotechnology and Bioinformatics

Institute of Bioinformatics and Applied Biotechnology (IBAB)

Research interests: Bioinformatics, computational genomics,
NGS data analysis, scientific programming and reproducible
workflow development.

## License

Distributed under the MIT License.
See LICENSE for details.
