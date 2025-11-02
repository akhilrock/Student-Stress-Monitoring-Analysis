# Analysis Queries & Notes

- Class distribution query: counts and percentage per stress type.
- Top drivers for Distress cohort: compute mean per item for Distress, subtract overall mean, rank deltas, list top 10.
- Ranking query: use DENSE_RANK() over partition by gender, age band, and stress type to return top-10 per segment.
- Filters: age between 15-30, gender, stress_type as needed.
- Provided SQL script (`sql/stress dataset final.sql`) contains table creation, cleaning updates, composite score calculation and example queries.
