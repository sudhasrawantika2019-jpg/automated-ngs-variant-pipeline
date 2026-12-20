import csv
import gzip
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class TestPipelineOutputs(unittest.TestCase):

    def test_annotated_vcf(self):
        path = ROOT / (
            "results/annotation/DRR977229_annotated.vcf.gz"
        )

        self.assertTrue(path.is_file())

        with gzip.open(path, "rt") as handle:
            records = [
                line.strip().split("\t")
                for line in handle
                if not line.startswith("#")
            ]

        self.assertEqual(len(records), 294)

        for record in records:
            self.assertTrue(
                any(
                    field.startswith("ANN=")
                    and field[4:] not in ("", ".")
                    for field in record[7].split(";")
                )
            )

    def test_variant_impact_distribution(self):
        path = ROOT / (
            "results/analysis/variant_impact_distribution.tsv"
        )

        with path.open() as handle:
            rows = list(csv.DictReader(handle, delimiter="\t"))

        counts = {
            row["impact"]: int(row["variant_count"])
            for row in rows
        }

        self.assertEqual(sum(counts.values()), 294)

        self.assertEqual(
            counts,
            {
                "HIGH": 12,
                "MODERATE": 77,
                "LOW": 85,
                "MODIFIER": 120
            }
        )

    def test_scientific_figures(self):
        figures = ROOT / "figures"

        for extension in ("png", "svg"):
            files = list(figures.glob(f"0[1-6]_*.{extension}"))

            self.assertEqual(len(files), 6)

            for path in files:
                self.assertGreater(path.stat().st_size, 0)

    def test_nextflow_modules(self):
        modules = [
            "fastqc",
            "trimmomatic",
            "reference_index",
            "alignment",
            "mark_duplicates",
            "variant_calling",
            "variant_filtering",
            "annotation",
            "python_analysis",
            "trimmed_fastqc",
            "multiqc"
        ]

        for module in modules:
            with self.subTest(module=module):
                self.assertTrue(
                    (ROOT / "modules" / f"{module}.nf").is_file()
                )


if __name__ == "__main__":
    unittest.main(verbosity=2)
