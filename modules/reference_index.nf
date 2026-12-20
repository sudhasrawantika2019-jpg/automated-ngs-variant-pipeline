process REFERENCE_INDEX {

    cpus 1
    memory '2 GB'

    input:
    path reference

    output:
    path "indexed_reference", emit: indexed

    script:
    """
    mkdir -p indexed_reference

    cp -L "${reference}" indexed_reference/reference.fasta

    bwa index indexed_reference/reference.fasta

    samtools faidx indexed_reference/reference.fasta
    """
}
