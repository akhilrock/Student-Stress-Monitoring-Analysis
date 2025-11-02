# Student Stress Monitoring Project

## Overview
Single-table survey dataset capturing student demographics and 24 Likert-scale (1–5) symptom/context items, plus a categorical stress type (Eustress / No Stress / Distress). The dataset supports analysis of stress drivers, cohort comparisons, and student ranking by composite stress score.

## Files
- `data/Stress_Dataset.csv` — raw CSV data (843 rows × 26 columns).
- `sql/stress dataset final.sql` — SQL script with table creation, data cleaning updates, composite score computation, and sample analysis queries.
- `analysis/` — markdown files describing cleaning steps and analysis notes.
- `docs/problem_statement.txt` — original problem statement summary.

## Key preprocessing steps
- Convert Likert items to INT.
- Recode `Gender` (0 → Female, 1 → Male).
- Standardize target values to Title Case.
- Create `age_valid` flag for ages 15–30.
- Compute `composite_score` by summing the 24 Likert items.

## Analysis & SQL examples
- Class distribution of stress types (counts & percentages).
- Top drivers for Distress cohort via mean-delta ranking (top 10 items).
- Rank students within Gender and Age band using `DENSE_RANK()` and return top-10 per segment.

## Author
**Thakur Akhil Singh**
