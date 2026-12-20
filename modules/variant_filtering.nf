process VARIANT_FILTERING {

    tag "${sample_id}"

    cpus 2
    memory '2 GB'

    publishDir "${params.outdir}/variants", mode: 'copy'

    input:
    tuple val(sample_id), path(vcf), path(tbi)
    path indexed_reference

    output:
    path "${sample_id}_normalized.vcf.gz"
    path "${sample_id}_normalized.vcf.gz.tbi"

    path "${sample_id}_basic_filtered.vcf.gz"
    path "${sample_id}_basic_filtered.vcf.gz.tbi"

    tuple val(sample_id),
        path("${sample_id}_stringent_filtered.vcf.gz"),
        path("${sample_id}_stringent_filtered.vcf.gz.tbi"),
        emit: stringent

    path "variant_filtering_summary.txt", emit: summary

    script:
    """
    set -o pipefail

    bcftools norm \
        -f indexed_reference/reference.fasta \
        --check-ref e \
        -m -any --keep-sum AD \
        -Oz -o ${sample_id}_normalized.vcf.gz \
        "${vcf}"

    bcftools index -t ${sample_id}_normalized.vcf.gz

    bcftools view \
        -i 'QUAL>=30 && FMT/DP>=10' \
        -Oz -o ${sample_id}_basic_filtered.vcf.gz \
        ${sample_id}_normalized.vcf.gz

    bcftools index -t ${sample_id}_basic_filtered.vcf.gz

    bcftools view -m2 -M2 -Ou "${vcf}" | \
    bcftools view \
        -i 'QUAL>=30 && FMT/DP>=10 && FMT/AD[0:1]>=5 && ((GT="het" && FMT/AD[0:1]/(FMT/AD[0:0]+FMT/AD[0:1])>=0.30 && FMT/AD[0:1]/(FMT/AD[0:0]+FMT/AD[0:1])<=0.70) || (GT="AA" && FMT/AD[0:1]/(FMT/AD[0:0]+FMT/AD[0:1])>=0.90))' \
        -Ou | \
    bcftools norm \
        -f indexed_reference/reference.fasta \
        --check-ref e \
        -Oz -o ${sample_id}_stringent_filtered.vcf.gz

    bcftools index -t ${sample_id}_stringent_filtered.vcf.gz

    {
        echo "Raw variants:"
        bcftools view -H "${vcf}" | wc -l

        echo "Normalized variants:"
        bcftools view -H ${sample_id}_normalized.vcf.gz | wc -l

        echo "Basic filtered variants:"
        bcftools view -H ${sample_id}_basic_filtered.vcf.gz | wc -l

        echo "Stringent filtered variants:"
        bcftools view -H ${sample_id}_stringent_filtered.vcf.gz | wc -l

        echo "Stringent SNPs:"
        bcftools view -v snps -H ${sample_id}_stringent_filtered.vcf.gz | wc -l

        echo "Stringent INDELs:"
        bcftools view -v indels -H ${sample_id}_stringent_filtered.vcf.gz | wc -l
    } > variant_filtering_summary.txt
    """
}
