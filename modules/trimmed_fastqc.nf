process TRIMMED_FASTQC {

    tag "${sample_id}"

    cpus 2
    memory '2 GB'

    publishDir "${params.outdir}/qc/trimmed", mode: 'copy'

    input:
    tuple val(sample_id), path(r1), path(r2)

    output:
    path "*_fastqc.html", emit: html
    path "*_fastqc.zip", emit: zip

    script:
    """
    fastqc --threads ${task.cpus} "${r1}" "${r2}"
    """
}
