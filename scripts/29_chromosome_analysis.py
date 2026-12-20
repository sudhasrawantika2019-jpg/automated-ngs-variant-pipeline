#!/usr/bin/env python3

from pathlib import Path
import pandas as pd

OUTPUT = Path("results/analysis")

REFERENCE_INDEX = Path(
    "data/reference/yeast_reference.fasta.fai"
)

variants = pd.read_csv(
    OUTPUT / "variant_impact_summary.tsv",
    sep="\t"
)

# Read chromosome lengths from FASTA index
reference = pd.read_csv(
    REFERENCE_INDEX,
    sep="\t",
    header=None,
    usecols=[0, 1],
    names=["chromosome", "length_bp"]
)

# Exclude mitochondrial chromosome
reference = reference.loc[
    reference["chromosome"] != "NC_001224.1"
].copy()

# Assign yeast chromosome names
roman = [
    "I", "II", "III", "IV",
    "V", "VI", "VII", "VIII",
    "IX", "X", "XI", "XII",
    "XIII", "XIV", "XV", "XVI"
]

chromosome_map = {
    f"NC_{1133+i:06d}": name
    for i, name in enumerate(roman)
}

reference["chromosome_name"] = (
    reference["chromosome"]
    .str.split(".").str[0]
    .map(chromosome_map)
)

if reference["chromosome_name"].isna().any():
    raise ValueError("Unknown chromosome accession")

# Count variant types per chromosome
counts = pd.crosstab(
    variants["chromosome"],
    variants["variant_type"]
).reindex(
    columns=["SNP", "INDEL"],
    fill_value=0
).reset_index()

# Count HIGH-impact variants
high_counts = (
    variants.loc[
        variants["highest_impact"] == "HIGH"
    ]
    .groupby("chromosome")
    .size()
    .rename("high_impact")
    .reset_index()
)

# Combine chromosome lengths and variant counts
summary = reference.merge(
    counts,
    on="chromosome",
    how="left",
    validate="one_to_one"
)

summary = summary.merge(
    high_counts,
    on="chromosome",
    how="left",
    validate="one_to_one"
)

columns = ["SNP", "INDEL", "high_impact"]

summary[columns] = (
    summary[columns].fillna(0).astype(int)
)

summary["total_variants"] = (
    summary["SNP"] + summary["INDEL"]
)

summary["variants_per_mb"] = (
    summary["total_variants"]
    / summary["length_bp"] * 1_000_000
).round(2)

# Preserve biological chromosome order
summary["chromosome_name"] = pd.Categorical(
    summary["chromosome_name"],
    categories=roman,
    ordered=True
)

summary = summary.sort_values("chromosome_name")

# Verify total variant counts
assert summary["total_variants"].sum() == len(variants)

assert summary["high_impact"].sum() == (
    variants["highest_impact"] == "HIGH"
).sum()

summary.to_csv(
    OUTPUT / "chromosome_variant_summary.tsv",
    sep="\t",
    index=False
)

print("\nCHROMOSOME-WISE VARIANT ANALYSIS")
print("-" * 60)

print(summary[
    ["chromosome_name", "length_bp", "SNP",
     "INDEL", "total_variants",
     "high_impact", "variants_per_mb"]
].to_string(index=False))

print("\nTotal nuclear chromosomes:", len(summary))

print("Total SNPs:", summary["SNP"].sum())
print("Total INDELs:", summary["INDEL"].sum())
print("Total variants:", summary["total_variants"].sum())

print("\nOverall variants per Mb:",
      round(len(variants) /
            summary["length_bp"].sum() * 1_000_000, 2))

print("\nTop five chromosomes by variant density:")

print(summary.nlargest(
    5, "variants_per_mb"
)[["chromosome_name", "variants_per_mb"]]
.to_string(index=False))

