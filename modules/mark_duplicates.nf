process MARK_DUPLICATES {

    tag "${sample_id}"

    cpus 4
    memory '4 GB'

    publishDir "${params.outdir}/alignment",
        mode: 'copy',
        pattern: '*.txt'

    input:
    tuple val(sample_id), path(bam), path(bai)

    output:
    tuple val(sample_id),
        path("${sample_id}_markdup.bam"),
        path("${sample_id}_markdup.bam.bai"),
        emit: bam

    path "duplicate_metrics.txt", emit: metrics
    path "flagstat_markdup.txt", emit: stats

    script:
    """
    set -o pipefail

    samtools collate -u -O "${bam}" | \
    samtools fixmate -m -u - - | \
    samtools sort -@ 1 -m 512M \
        -o fixmate_sorted.bam -

    samtools markdup -@ 2 -s \
        fixmate_sorted.bam \
        ${sample_id}_markdup.bam \
        2> duplicate_metrics.txt

    samtools quickcheck -v ${sample_id}_markdup.bam

    samtools index ${sample_id}_markdup.bam

    samtools flagstat ${sample_id}_markdup.bam \
        > flagstat_markdup.txt

    rm fixmate_sorted.bam
    """
}
