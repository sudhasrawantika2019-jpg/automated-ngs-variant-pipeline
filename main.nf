nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc'

workflow {

    reads_ch = Channel.fromFilePairs(
        params.reads,
        size: 2,
        checkIfExists: true
    )

    FASTQC(reads_ch)
}
