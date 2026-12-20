process PYTHON_ANALYSIS {

    tag "${sample_id}"

    cpus 2
    memory '3 GB'

    publishDir "${params.outdir}/analysis",
        mode: 'copy'

    input:
    tuple val(sample_id), path(vcf), path(tbi)
    path indexed_reference
    path analysis_scripts

    output:
    path "results/analysis", emit: tables
    path "figures", emit: plots

    script:
    """
    mkdir -p results/annotation results/analysis
    mkdir -p data/reference figures

    ln -s "\$PWD/${vcf}" \
        results/annotation/DRR977229_annotated.vcf.gz

    ln -s "\$PWD/indexed_reference/reference.fasta.fai" \
        data/reference/yeast_reference.fasta.fai

    "${params.python}" 26_parse_annotated_vcf.py
    "${params.python}" 27_analyze_variant_impacts.py
    "${params.python}" 28_identify_high_impact_variants.py
    "${params.python}" 29_chromosome_analysis.py
    "${params.python}" 30_generate_figures.py
    """
}
