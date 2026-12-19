#!/usr/bin/env python3

import gzip
import re
from pathlib import Path
from collections import defaultdict

REF = Path("data/reference")

mapping = defaultdict(set)
expected = set()

with (REF / "yeast_annotation_snpeff.gff").open() as handle:
    for line in handle:
        if line.startswith("##FASTA"):
            break

        if line.startswith("#"):
            continue

        fields = line.rstrip("\n").split("\t")

        if len(fields) != 9 or fields[2] != "CDS":
            continue

        attrs = dict(
            item.split("=", 1)
            for item in fields[8].split(";")
            if "=" in item
        )

        parents = attrs.get("Parent", "").split(",")
        protein = attrs.get("protein_id")

        for transcript in parents:
            if transcript:
                expected.add(transcript)

                if protein:
                    mapping[protein].add(transcript)


def read_fasta(path):
    header = None
    sequence = []

    with gzip.open(path, "rt") as handle:
        for line in handle:
            line = line.strip()

            if line.startswith(">"):
                if header is not None:
                    yield header, "".join(sequence)

                header = line[1:]
                sequence = []
            else:
                sequence.append(line)

        if header is not None:
            yield header, "".join(sequence)


def prepare_fasta(source, output, sequence_type):
    records = defaultdict(set)
    unmatched = 0

    for header, sequence in read_fasta(source):

        if sequence_type == "CDS":
            match = re.search(
                r"\[protein_id=([^\]]+)\]", header
            )
            protein = match.group(1) if match else None
        else:
            protein = header.split()[0]

        if protein not in mapping:
            unmatched += 1
            continue

        for transcript in mapping[protein]:
            records[transcript].add(sequence)

    written = set()
    ambiguous = set()

    with output.open("w") as handle:
        for transcript, sequences in sorted(records.items()):

            if len(sequences) != 1:
                ambiguous.add(transcript)
                continue

            sequence = next(iter(sequences))
            handle.write(f">{transcript}\n")

            for i in range(0, len(sequence), 60):
                handle.write(sequence[i:i+60] + "\n")

            written.add(transcript)

    print(f"\n{sequence_type} validation")
    print(f"Sequences written: {len(written)}")
    print(f"Unmatched source records: {unmatched}")
    print(f"Ambiguous transcripts: {len(ambiguous)}")
    print(f"Missing transcripts: {len(expected - written)}")

    missing_file = REF / f"missing_{sequence_type.lower()}_ids.txt"
    missing_file.write_text(
        "\n".join(sorted(expected - written)) + "\n"
    )


print(f"Unique protein accessions: {len(mapping)}")
print(f"Expected coding transcripts: {len(expected)}")

prepare_fasta(
    REF / "yeast_cds.fna.gz",
    REF / "snpeff_cds.fa",
    "CDS"
)

prepare_fasta(
    REF / "yeast_protein.faa.gz",
    REF / "snpeff_protein.fa",
    "Protein"
)
