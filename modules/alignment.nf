process ALIGNMENT {

    tag "${sample_id}"

    cpus 4
    memory '4 GB'

    publishDir "${params.outdir}/alignment",
        mode: 'copy',
        pattern: '*.txt'

    input:
    tuple val(sample_id), path(r1), path(r2)
    path indexed_reference

    output:
    tuple val(sample_id),
        path("${sample_id}_sorted.bam"),
        path("${sample_id}_sorted.bam.bai"),
        emit: bam

    path "alignment_flagstat.txt", emit: stats
    path "bwa_alignment.txt", emit: log

    script:
    """
    set -o pipefail

    bwa mem -t 2 \
        -R '@RG\\tID:DRR977229\\tSM:YPL164C-8\\tPL:ILLUMINA\\tLB:DRR977229' \
        indexed_reference/reference.fasta \
        "${r1}" "${r2}" \
        2> bwa_alignment.txt | \
        samtools sort -@ 1 -m 512M \
        -o ${sample_id}_sorted.bam -

    samtools quickcheck -v ${sample_id}_sorted.bam

    samtools index ${sample_id}_sorted.bam

    samtools flagstat ${sample_id}_sorted.bam \
        > alignment_flagstat.txt
    """
}
