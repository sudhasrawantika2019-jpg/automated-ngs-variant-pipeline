process TRIMMOMATIC {

    tag "${sample_id}"

    cpus 4
    memory '4 GB'

    publishDir "${params.outdir}/trimming",
        mode: 'copy',
        pattern: '*.txt'

    input:
    tuple val(sample_id), path(reads)

    output:
    tuple val(sample_id),
        path("${sample_id}_R1_paired.fastq.gz"),
        path("${sample_id}_R2_paired.fastq.gz"),
        emit: paired

    path "*_unpaired.fastq.gz", emit: unpaired
    path "trimmomatic_summary.txt", emit: summary

    script:
    """
    trimmomatic PE -threads ${task.cpus} -phred33 \
        ${reads[0]} ${reads[1]} \
        ${sample_id}_R1_paired.fastq.gz \
        ${sample_id}_R1_unpaired.fastq.gz \
        ${sample_id}_R2_paired.fastq.gz \
        ${sample_id}_R2_unpaired.fastq.gz \
        LEADING:3 TRAILING:3 SLIDINGWINDOW:4:20 MINLEN:50 \
        2> trimmomatic_summary.txt
    """
}
