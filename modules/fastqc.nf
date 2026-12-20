process FASTQC {

    tag "${sample_id}"

    cpus 2
    memory '2 GB'

    publishDir "${params.outdir}/qc/raw", mode: 'copy'

    input:
    tuple val(sample_id), path(reads)

    output:
    path "*_fastqc.html", emit: html
    path "*_fastqc.zip", emit: zip

    script:
    """
    fastqc --threads ${task.cpus} ${reads.join(' ')}
    """
}
