# Data Cleaning & Preprocessing Steps

1. Cast all Likert items to integer (INT).
2. Recode Gender: 0 → 'Female', 1 → 'Male' (store as text/varchar).
3. Standardize stress target values to Title Case: Eustress / No Stress / Distress.
4. Create `age_valid` flag: 1 if age between 15 and 30, else 0.
5. Build `composite_score` as the sum of the 24 Likert items (higher → more symptoms).
6. Flag rows with missing/invalid demographics or missing Likert items for review.
