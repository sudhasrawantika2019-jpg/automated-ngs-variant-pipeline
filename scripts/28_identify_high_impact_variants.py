#!/usr/bin/env python3

from pathlib import Path
import pandas as pd

OUTPUT = Path("results/analysis")

annotations = pd.read_csv(
    OUTPUT / "functional_annotations.tsv",
    sep="\t",
    keep_default_na=False
)

summary = pd.read_csv(
    OUTPUT / "variant_impact_summary.tsv",
    sep="\t"
)

# Select HIGH-impact annotation entries
high = annotations.loc[
    annotations["impact"] == "HIGH"
].copy()

# Identify warnings in HIGH-impact annotations
high["high_impact_warning"] = (
    high["warnings"]
    .str.contains(r"WARNING_|ERROR_", regex=True)
)

# Add variant quality and overall warning status
high = high.merge(
    summary[
        ["variant_id", "quality", "variant_type",
         "has_warning"]
    ],
    on="variant_id",
    how="left",
    validate="many_to_one"
)

# Prioritize warning-free annotations,
# followed by higher variant quality
high = high.sort_values(
    ["high_impact_warning", "quality"],
    ascending=[True, False]
)

high.to_csv(
    OUTPUT / "high_impact_candidates.tsv",
    sep="\t",
    index=False
)

# Summarize warnings at unique variant level
warning_status = (
    high.groupby("variant_id")["high_impact_warning"]
    .any()
)

print("\nHIGH-IMPACT VARIANT ANALYSIS")
print("-" * 50)

print("HIGH-impact annotation entries:", len(high))

print("Unique HIGH-impact variants:",
      high["variant_id"].nunique())

print("Variants with HIGH-impact warnings:",
      warning_status.sum())

print("Variants without HIGH-impact warnings:",
      (~warning_status).sum())

print("\nUnique annotated gene IDs:",
      high.loc[high["gene_id"] != "",
               "gene_id"].nunique())

print("\nPredicted consequences:")
print(high["consequence"].value_counts())

print("\nHIGH-IMPACT CANDIDATES")

columns = [
    "chromosome",
    "position",
    "gene_name",
    "gene_id",
    "consequence",
    "hgvs_c",
    "hgvs_p",
    "quality",
    "high_impact_warning"
]

print(high[columns].to_string(index=False))

print("\nAnnotation warning details:")

print(
    high.loc[
        high["high_impact_warning"],
        ["variant_id", "gene_name", "warnings"]
    ].to_string(index=False)
)

