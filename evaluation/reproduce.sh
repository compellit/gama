#!/usr/bin/env bash
# Reproduce the published scansion results on the test set in evaluation/data/
# and check them against the expected figures (see evaluation/README.md).
#
# Usage: bash evaluation/reproduce.sh [OUTPUT.tsv]
#
# OUTPUT.tsv (default: scansion_eval.tsv in the current directory) gets the
# per-line results. Exits with a non-zero status if the figures differ.

set -euo pipefail

EVAL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$EVAL_DIR/data"
OUTPUT="${1:-scansion_eval.tsv}"
LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

python "$EVAL_DIR/evaluate_scansion.py" \
    "$DATA_DIR/gl_scansion_gold_test_010_corr.tsv" \
    --metadata "$DATA_DIR/merged_df_test_010.tsv" \
    -o "$OUTPUT" | tee "$LOG"

EXPECTED='Lines: 800, poems: 34
Stress pattern accuracy:   705/800 (88.12%)
Meter accuracy:            779/800 (97.38%)

Stress pattern accuracy for lines with each metrical license:
  has_synalepha                  337/397 (84.89%)
  has_dialepha                    26/ 32 (81.25%)
  has_syneresis                   27/ 36 (75.00%)
  has_dieresis                     3/  6 (50.00%)
  has_slph_across_punctuation     27/ 30 (90.00%)
  has_complex_slph                10/ 12 (83.33%)
  has_no_diphth_across_word_b     19/ 24 (79.17%)'

echo
if diff <(echo "$EXPECTED") <(sed -n '/^Lines:/,$p' "$LOG"); then
    echo "OK: the results match the published figures."
else
    echo "MISMATCH: the results differ from the published figures (diff above: < expected, > obtained)." >&2
    exit 1
fi
