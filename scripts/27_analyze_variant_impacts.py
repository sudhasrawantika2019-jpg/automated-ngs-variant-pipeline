#!/usr/bin/env python3

from pathlib import Path
import pandas as pd

OUTPUT = Path("results/analysis")

variants = pd.read_csv(
    OUTPUT / "variants.tsv", sep="\t"
)

annotations = pd.read_csv(
    OUTPUT / "functional_annotations.tsv",
    sep="\t",
    keep_default_na=False
)

impact_rank = {
    "HIGH": 4,
    "MODERATE": 3,
    "LOW": 2,
    "MODIFIER": 1
}

annotations["impact_rank"] = (
    annotations["impact"].map(impact_rank)
)

if annotations["impact_rank"].isna().any():
    raise ValueError("Unexpected impact category")

# Identify annotations containing warnings or errors
annotations["has_warning"] = (
    annotations["warnings"]
    .str.contains(r"WARNING_|ERROR_", regex=True)
)

# Select the highest predicted impact for each variant
highest = (
    annotations
    .sort_values("impact_rank", ascending=False)
    .drop_duplicates(subset="variant_id")
    [["variant_id", "impact"]]
    .rename(columns={"impact": "highest_impact"})
)

# Determine whether each variant has any warning
warning_summary = (
    annotations.groupby("variant_id")["has_warning"]
    .any()
    .reset_index()
)

# Merge annotation summaries with variant records
summary = variants.merge(
    highest,
    on="variant_id",
    how="left",
    validate="one_to_one"
)

summary = summary.merge(
    warning_summary,
    on="variant_id",
    how="left",
    validate="one_to_one"
)

if summary["highest_impact"].isna().any():
    raise ValueError("Variants with missing annotations")

impact_counts = (
    summary["highest_impact"]
    .value_counts()
    .reindex(impact_rank.keys(), fill_value=0)
    .rename_axis("impact")
    .reset_index(name="variant_count")
)

impact_counts["percentage"] = (
    impact_counts["variant_count"]
    / len(summary) * 100
).round(2)

summary.to_csv(
    OUTPUT / "variant_impact_summary.tsv",
    sep="\t", index=False
)

impact_counts.to_csv(
    OUTPUT / "variant_impact_distribution.tsv",
    sep="\t", index=False
)

print("\nVARIANT-LEVEL IMPACT DISTRIBUTION")
print(impact_counts.to_string(index=False))

print("\nTotal variants:", len(summary))

print("Variants with warnings:",
      summary["has_warning"].sum())

print("Variants without warnings:",
      (~summary["has_warning"]).sum())

print("\nImpact distribution by variant type:")

print(pd.crosstab(
    summary["variant_type"],
    summary["highest_impact"]
))

