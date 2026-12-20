nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc'
include { TRIMMOMATIC } from './modules/trimmomatic'

workflow {

    reads_ch = Channel.fromFilePairs(
        params.reads,
        size: 2,
        checkIfExists: true
    )

    FASTQC(reads_ch)

    TRIMMOMATIC(reads_ch)
}
