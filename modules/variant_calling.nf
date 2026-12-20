process VARIANT_CALLING {

    tag "${sample_id}"

    cpus 2
    memory '4 GB'

    publishDir "${params.outdir}/variants", mode: 'copy'

    input:
    tuple val(sample_id), path(bam), path(bai)
    path indexed_reference

    output:
    tuple val(sample_id),
        path("${sample_id}_raw.vcf.gz"),
        path("${sample_id}_raw.vcf.gz.tbi"),
        emit: vcf

    path "raw_variant_stats.txt", emit: stats

    script:
    """
    set -o pipefail

    REGIONS=\$(cut -f1 indexed_reference/reference.fasta.fai | \
        grep -v '^NC_001224.1\$' | paste -sd, -)

    bcftools mpileup \
        -f indexed_reference/reference.fasta \
        -r "\$REGIONS" \
        -q 20 -Q 20 -d 1000 \
        -a FORMAT/DP,FORMAT/AD \
        -Ou "${bam}" | \
    bcftools call -m -v \
        --ploidy 2 \
        -Oz -o ${sample_id}_raw.vcf.gz

    bcftools index -t ${sample_id}_raw.vcf.gz

    bcftools stats ${sample_id}_raw.vcf.gz \
        > raw_variant_stats.txt
    """
}
