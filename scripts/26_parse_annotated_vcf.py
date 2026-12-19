#!/usr/bin/env python3

import gzip
from pathlib import Path

import pandas as pd


INPUT = Path(
    "results/annotation/DRR977229_annotated.vcf.gz"
)

OUTPUT = Path("results/analysis")
OUTPUT.mkdir(parents=True, exist_ok=True)


def parse_info(info_string):
    """Convert the VCF INFO field into a dictionary."""

    info = {}

    for item in info_string.split(";"):
        if "=" in item:
            key, value = item.split("=", 1)
            info[key] = value
        else:
            info[item] = True

    return info


def parse_vcf(vcf_path):
    """Extract variant records and functional annotations."""

    variants = []
    annotations = []

    with gzip.open(vcf_path, "rt") as handle:

        for line in handle:

            if line.startswith("#"):
                continue

            fields = line.rstrip("\n").split("\t")

            chrom, pos, _, ref, alt, qual, filt, info = fields[:8]

            variant_id = f"{chrom}:{pos}:{ref}:{alt}"

            info_dict = parse_info(info)

            variant_type = (
                "SNP" if len(ref) == 1 and len(alt) == 1
                else "INDEL" if len(ref) != len(alt)
                else "OTHER"
            )

            variant = {
                "variant_id": variant_id,
                "chromosome": chrom,
                "position": int(pos),
                "reference": ref,
                "alternate": alt,
                "quality": float(qual) if qual != "." else None,
                "filter": filt,
                "variant_type": variant_type,
            }

            variants.append(variant)

            ann_string = info_dict.get("ANN", "")

            if not ann_string or ann_string == ".":
                continue

            for entry in ann_string.split(","):

                ann = entry.split("|")

                if len(ann) != 16:
                    raise ValueError(
                        f"Unexpected ANN format: {variant_id}"
                    )

                annotation = {
                    "variant_id": variant_id,
                    "chromosome": chrom,
                    "position": int(pos),
                    "reference": ref,
                    "alternate": alt,
                    "allele": ann[0],
                    "consequence": ann[1],
                    "impact": ann[2],
                    "gene_name": ann[3],
                    "gene_id": ann[4],
                    "feature_type": ann[5],
                    "transcript_id": ann[6],
                    "transcript_biotype": ann[7],
                    "rank": ann[8],
                    "hgvs_c": ann[9],
                    "hgvs_p": ann[10],
                    "cdna_position": ann[11],
                    "cds_position": ann[12],
                    "protein_position": ann[13],
                    "distance": ann[14],
                    "warnings": ann[15],
                }

                annotations.append(annotation)

    return pd.DataFrame(variants), pd.DataFrame(annotations)


def main():

    variants, annotations = parse_vcf(INPUT)

    variants.to_csv(
        OUTPUT / "variants.tsv",
        sep="\t",
        index=False
    )

    annotations.to_csv(
        OUTPUT / "functional_annotations.tsv",
        sep="\t",
        index=False
    )

    print("\nVCF PARSING SUMMARY")
    print("-" * 40)

    print("Variant records:", len(variants))
    print("Unique variant IDs:", variants["variant_id"].nunique())
    print("Annotation entries:", len(annotations))
    print("Variants with annotations:",
          annotations["variant_id"].nunique())

    print("\nVariant types:")
    print(variants["variant_type"].value_counts())

    print("\nAnnotation impacts:")
    print(annotations["impact"].value_counts())

    print("\nOutput files:")
    print(OUTPUT / "variants.tsv")
    print(OUTPUT / "functional_annotations.tsv")


if __name__ == "__main__":
    main()
