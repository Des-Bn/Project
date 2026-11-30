# Example data

`example_data.csv` contains illustrative mouse activity values prepared for the lab retreat. They were not collected from animals and must not be used as experimental evidence. There is one row per mouse; the design is balanced across four batches and two groups (n = 3 per group per batch).

| Column | Description |
| --- | --- |
| `mouse_id` | Unique example animal identifier |
| `batch` | Experimental batch (B1–B4) |
| `group` | CON = control; SIS = social instability stress |
| `movement_per_hour` | Example movement events per hour |

Keep the original CSV unchanged during the analysis exercises. If you want to explore a QC failure, use a temporary local copy. The example is deliberately small and has no repeated measures or cage-level metadata. A real study would require an appropriate experimental unit, design and model; batch adjustment alone would not resolve all possible confounding.

Quick checks: 24 rows, 24 distinct IDs, 12 observations per group, no missing activity values. The unadjusted group means are approximately 17.48 (CON) and 19.34 (SIS) events/hour.
