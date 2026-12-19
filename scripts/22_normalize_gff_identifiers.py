#!/usr/bin/env python3

from pathlib import Path
from collections import Counter

source = Path("data/reference/yeast_annotation.gff")
output = Path("data/reference/yeast_annotation_snpeff.gff")

counts = Counter()

with source.open() as src, output.open("w") as dst:
    for line in src:
        if line.startswith("##FASTA"):
            dst.write(line)
            dst.writelines(src)
            break

        if line.startswith("#") or not line.strip():
            dst.write(line)
            continue

        fields = line.rstrip("\n").split("\t")

        if len(fields) != 9:
            raise ValueError(f"Invalid GFF record: {line}")

        attributes = fields[8].split(";")

        for i, attribute in enumerate(attributes):
            key, sep, value = attribute.partition("=")

            if key in {"ID", "Parent"}:
                identifiers = value.split(",")
                normalized = [
                    x.removeprefix("rna-")
                    for x in identifiers
                ]

                if identifiers != normalized:
                    counts[key] += 1

                attributes[i] = key + sep + ",".join(normalized)

        fields[8] = ";".join(attributes)
        dst.write("\t".join(fields) + "\n")

        counts["features"] += 1

print("GFF identifier normalization completed")

for key, value in counts.items():
    print(f"{key}: {value}")

print(f"Output: {output}")
