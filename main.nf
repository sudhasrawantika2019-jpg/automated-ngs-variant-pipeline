nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc'
include { TRIMMOMATIC } from './modules/trimmomatic'
include { REFERENCE_INDEX } from './modules/reference_index'
include { ALIGNMENT } from './modules/alignment'
include { MARK_DUPLICATES } from './modules/mark_duplicates'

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
}
