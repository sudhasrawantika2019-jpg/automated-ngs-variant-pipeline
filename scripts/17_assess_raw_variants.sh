#!/usr/bin/env bash
set -euo pipefail

OUTPUT="results/variants"
VCF="$OUTPUT/DRR977229_raw.vcf.gz"

echo "Extracting variant-level information"

printf "CHROM\tPOS\tREF\tALT\tQUAL\tGT\tDP\tAD\n" \
    > "$OUTPUT/raw_variant_metrics.tsv"

bcftools query \
    -f '%CHROM\t%POS\t%REF\t%ALT\t%QUAL[\t%GT\t%DP\t%AD]\n' \
    "$VCF" >> "$OUTPUT/raw_variant_metrics.tsv"

echo "Assessing biallelic heterozygous allele balance"

awk -F '\t' '
NR > 1 && $6 == "0/1" && $4 !~ /,/ {
    n = split($8, ad, ",")
    if (n != 2 || ad[1] == "." || ad[2] == ".") next
    total = ad[1] + ad[2]
    if (total > 0) {
        af = ad[2] / total
        count++
        sum += af

        if (af < 0.2) low++
        else if (af < 0.3) moderate_low++
        else if (af <= 0.7) balanced++
        else high++
    }
}
END {
    print "Biallelic heterozygous records assessed:", count+0
    if (count > 0)
        printf "Mean alternative allele fraction: %.4f\n", sum/count
    print "AF below 0.20:", low+0
    print "AF 0.20 to below 0.30:", moderate_low+0
    print "AF 0.30 to 0.70:", balanced+0
    print "AF above 0.70:", high+0
}' "$OUTPUT/raw_variant_metrics.tsv" |
tee "$OUTPUT/allele_balance_summary.txt"

echo "Assessing variant quality and depth"

awk -F '\t' '
NR > 1 {
    total++
    if ($5 != "." && $5 >= 30) qual30++
    if ($5 != "." && $5 >= 50) qual50++
    if ($5 != "." && $5 >= 100) qual100++
    if ($7 != "." && $7 >= 10) dp10++
    if ($7 != "." && $7 >= 20) dp20++
    if ($5 != "." && $7 != "." &&
        $5 >= 30 && $7 >= 10) combined++
}
END {
    print "Total variants:", total+0
    print "QUAL >= 30:", qual30+0
    print "QUAL >= 50:", qual50+0
    print "QUAL >= 100:", qual100+0
    print "DP >= 10:", dp10+0
    print "DP >= 20:", dp20+0
    print "QUAL >= 30 and DP >= 10:", combined+0
}' "$OUTPUT/raw_variant_metrics.tsv" |
tee "$OUTPUT/variant_quality_summary.txt"

echo "Raw variant assessment completed"
