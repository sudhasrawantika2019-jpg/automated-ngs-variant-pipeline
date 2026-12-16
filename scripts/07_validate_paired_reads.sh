#!/usr/bin/env bash

set -euo pipefail

R1="data/raw/normalized/DRR977229_normalized_1.fastq"
R2="data/raw/normalized/DRR977229_normalized_2.fastq"

mkdir -p results/validation

{
    echo "Validating paired-end FASTQ files"

    paste "$R1" "$R2" | awk -F '\t' '
    NR % 4 == 1 {
        if ($1 != $2 || $1 !~ /^@/) mismatch++
    }
    NR % 4 == 2 {
        len1 = length($1)
        len2 = length($2)
    }
    NR % 4 == 3 {
        if ($1 !~ /^\+/ || $2 !~ /^\+/) invalid++
    }
    NR % 4 == 0 {
        pairs++
        if (length($1) != len1 ||
            length($2) != len2) invalid++
    }
    END {
        print "Total read pairs:", pairs
        print "Mismatched headers:", mismatch+0
        print "Invalid records:", invalid+0

        if (NR % 4 != 0 || mismatch ||
            invalid || pairs != 4481382) exit 1

        print "Paired-end validation: PASSED"
    }'
} | tee results/validation/paired_reads_validation.txt
