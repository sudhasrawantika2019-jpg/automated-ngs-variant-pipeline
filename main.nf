nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc'
include { TRIMMOMATIC } from './modules/trimmomatic'
include { REFERENCE_INDEX } from './modules/reference_index'
include { ALIGNMENT } from './modules/alignment'
include { MARK_DUPLICATES } from './modules/mark_duplicates'
include { VARIANT_CALLING } from './modules/variant_calling'
include { VARIANT_FILTERING } from './modules/variant_filtering'
include { ANNOTATION } from './modules/annotation'

include { PYTHON_ANALYSIS } from './modules/python_analysis'

include { TRIMMED_FASTQC } from './modules/trimmed_fastqc'
include { MULTIQC } from './modules/multiqc'

workflow {

    reads_ch = Channel.fromFilePairs(
        params.reads,
        size: 2,
        checkIfExists: true
    )

    reference_ch = Channel.value(
        file(params.reference, checkIfExists: true)
    )

    FASTQC(reads_ch)

    TRIMMOMATIC(reads_ch)

    REFERENCE_INDEX(reference_ch)

    ALIGNMENT(
        TRIMMOMATIC.out.paired,
        REFERENCE_INDEX.out.indexed
    )

    MARK_DUPLICATES(ALIGNMENT.out.bam)

    VARIANT_CALLING(
        MARK_DUPLICATES.out.bam,
        REFERENCE_INDEX.out.indexed
    )

    VARIANT_FILTERING(
        VARIANT_CALLING.out.vcf,
        REFERENCE_INDEX.out.indexed
    )

    ANNOTATION(
        VARIANT_FILTERING.out.stringent,
        Channel.value(file("${params.snpeff_home}/snpEff.jar", checkIfExists: true)),
        Channel.value(file("${params.snpeff_home}/snpEff.config", checkIfExists: true)),
        Channel.value(file("${params.snpeff_home}/data", checkIfExists: true))
    )

    PYTHON_ANALYSIS(
        ANNOTATION.out.annotated,
        REFERENCE_INDEX.out.indexed,
        Channel.value(
            files("${projectDir}/scripts/2[6-9]_*.py") +
            files("${projectDir}/scripts/30_*.py")
        )
    )

    TRIMMED_FASTQC(TRIMMOMATIC.out.paired)

    MULTIQC(
        FASTQC.out.zip.collect(),
        TRIMMED_FASTQC.out.zip.collect(),
        TRIMMOMATIC.out.summary.collect()
    )
}
