process MULTIQC {

    cpus 1
    memory '2 GB'

    publishDir "${params.outdir}/qc/multiqc", mode: 'copy'

    input:
    path raw_qc, stageAs: 'raw_qc/*'
    path trimmed_qc, stageAs: 'trimmed_qc/*'
    path trimming_logs, stageAs: 'trimming/*'

    output:
    path "multiqc_report.html"
    path "multiqc_report_data"

    script:
    """
    multiqc raw_qc trimmed_qc trimming \
        --filename multiqc_report.html \
        --title "Automated NGS Variant Pipeline - Quality Assessment" \
        --force
    """
}
