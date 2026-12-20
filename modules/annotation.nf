process ANNOTATION {

    tag "${sample_id}"

    cpus 2
    memory '5 GB'

    publishDir "${params.outdir}/annotation", mode: 'copy'

    input:
    tuple val(sample_id), path(vcf), path(tbi)
    path snpeff_jar
    path snpeff_config
    path snpeff_data

    output:
    tuple val(sample_id),
        path("${sample_id}_annotated.vcf.gz"),
        path("${sample_id}_annotated.vcf.gz.tbi"),
        emit: annotated

    path "snpeff_summary.html"
    path "snpeff_summary.genes.txt", optional: true
    path "snpeff_annotation.txt"
    path "annotation_validation.txt"

    script:
    """
    set -o pipefail

    java -Xmx4g -jar "${snpeff_jar}" ann \
        -c "${snpeff_config}" \
        -dataDir "\$PWD/${snpeff_data}" \
        -noDownload -v \
        -stats snpeff_summary.html \
        yeast_R64_RefSeq \
        "${vcf}" \
        2> snpeff_annotation.txt | \
        bgzip -c > ${sample_id}_annotated.vcf.gz

    bcftools index -t ${sample_id}_annotated.vcf.gz

    INPUT_COUNT=\$(bcftools view -H "${vcf}" | wc -l)
    OUTPUT_COUNT=\$(bcftools view -H ${sample_id}_annotated.vcf.gz | wc -l)
    ANN_COUNT=\$(bcftools query -f '%INFO/ANN\\n' \
        ${sample_id}_annotated.vcf.gz | grep -vc '^\\.\$')

    {
        echo "Input variants: \$INPUT_COUNT"
        echo "Annotated variants: \$OUTPUT_COUNT"
        echo "Variants with ANN field: \$ANN_COUNT"
    } > annotation_validation.txt

    test "\$INPUT_COUNT" -eq "\$OUTPUT_COUNT"
    test "\$OUTPUT_COUNT" -eq "\$ANN_COUNT"

    echo "Annotation validation: PASSED" >> annotation_validation.txt
    """
}
