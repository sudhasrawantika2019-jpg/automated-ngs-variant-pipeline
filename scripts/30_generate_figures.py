#!/usr/bin/env python3

from pathlib import Path

import pandas as pd
import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt

ANALYSIS = Path("results/analysis")
FIGURES = Path("figures")

FIGURES.mkdir(parents=True, exist_ok=True)

variants = pd.read_csv(
    ANALYSIS / "variant_impact_summary.tsv",
    sep="\t"
)

impacts = pd.read_csv(
    ANALYSIS / "variant_impact_distribution.tsv",
    sep="\t"
)

chromosomes = pd.read_csv(
    ANALYSIS / "chromosome_variant_summary.tsv",
    sep="\t"
)

high = pd.read_csv(
    ANALYSIS / "high_impact_candidates.tsv",
    sep="\t"
)

plt.rcParams.update({
    "font.size": 11,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.titleweight": "bold"
})

COLORS = {
    "HIGH": "#C0392B",
    "MODERATE": "#E67E22",
    "LOW": "#27AE60",
    "MODIFIER": "#95A5A6",
    "SNP": "#2874A6",
    "INDEL": "#D35400"
}


def save_figure(fig, filename):

    fig.tight_layout()

    for extension in ["png", "svg"]:

        fig.savefig(
            FIGURES / f"{filename}.{extension}",
            dpi=300,
            bbox_inches="tight"
        )

    plt.close(fig)

    print("Saved:", filename)


# Figure 1: Variant types

counts = variants["variant_type"].value_counts()

fig, ax = plt.subplots(figsize=(6, 5))

bars = ax.bar(
    counts.index,
    counts.values,
    color=[COLORS[x] for x in counts.index]
)

ax.bar_label(bars, padding=3)

ax.set_title("Distribution of Filtered Variants")
ax.set_ylabel("Number of variants")
ax.set_ylim(0, counts.max() * 1.15)

save_figure(fig, "01_variant_types")


# Figure 2: Functional impacts

fig, ax = plt.subplots(figsize=(8, 5))

bars = ax.bar(
    impacts["impact"],
    impacts["variant_count"],
    color=[COLORS[x] for x in impacts["impact"]]
)

ax.bar_label(bars, padding=3)

ax.set_title("Highest Predicted Functional Impact")
ax.set_ylabel("Number of unique variants")

ax.set_ylim(
    0, impacts["variant_count"].max() * 1.15
)

save_figure(fig, "02_functional_impacts")


# Figure 3: Chromosome distribution

fig, ax = plt.subplots(figsize=(12, 6))

ax.bar(
    chromosomes["chromosome_name"],
    chromosomes["SNP"],
    label="SNP",
    color=COLORS["SNP"]
)

ax.bar(
    chromosomes["chromosome_name"],
    chromosomes["INDEL"],
    bottom=chromosomes["SNP"],
    label="INDEL",
    color=COLORS["INDEL"]
)

ax.set_title("Chromosome-wise Variant Distribution")
ax.set_xlabel("Yeast chromosome")
ax.set_ylabel("Number of variants")
ax.legend(frameon=False)

save_figure(fig, "03_chromosome_distribution")


# Figure 4: Variant density

fig, ax = plt.subplots(figsize=(12, 6))

ax.bar(
    chromosomes["chromosome_name"],
    chromosomes["variants_per_mb"],
    color="#2874A6"
)

overall_density = (
    len(variants)
    / chromosomes["length_bp"].sum()
    * 1_000_000
)

ax.axhline(
    overall_density,
    color="#C0392B",
    linestyle="--",
    label=f"Overall density: {overall_density:.2f}/Mb"
)

ax.set_title("Chromosome-wise Variant Density")
ax.set_xlabel("Yeast chromosome")
ax.set_ylabel("Variants per Mb")
ax.legend(frameon=False)

save_figure(fig, "04_variant_density")


# Figure 5: Annotation warnings

warning_counts = [
    (~variants["has_warning"]).sum(),
    variants["has_warning"].sum()
]

fig, ax = plt.subplots(figsize=(7, 5))

bars = ax.bar(
    ["Without warnings", "With warnings"],
    warning_counts,
    color=["#27AE60", "#E67E22"]
)

ax.bar_label(bars, padding=3)

ax.set_title("Variant Annotation Warning Status")
ax.set_ylabel("Number of variants")
ax.set_ylim(0, max(warning_counts) * 1.15)

save_figure(fig, "05_annotation_warnings")


# Figure 6: HIGH-impact candidate genes

gene_counts = (
    high.groupby(
        ["gene_name", "high_impact_warning"]
    )["variant_id"]
    .nunique()
    .unstack(fill_value=0)
    .reindex(columns=[False, True], fill_value=0)
)

gene_counts["total"] = gene_counts.sum(axis=1)

gene_counts = gene_counts.sort_values("total")

fig, ax = plt.subplots(figsize=(9, 6))

ax.barh(
    gene_counts.index,
    gene_counts[False],
    color="#27AE60",
    label="Without warnings"
)

ax.barh(
    gene_counts.index,
    gene_counts[True],
    left=gene_counts[False],
    color="#E67E22",
    label="With warnings"
)

ax.set_title("HIGH-impact Candidate Gene Distribution")
ax.set_xlabel("Unique variants per gene")
ax.set_xticks(range(int(gene_counts["total"].max()) + 1))
ax.legend(frameon=False)

save_figure(fig, "06_high_impact_genes")


print("\nAll six scientific figures generated.")
