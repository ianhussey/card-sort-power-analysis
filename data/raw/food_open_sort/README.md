# Food products open card sort

Open card sort of 44 UK supermarket food products (shown as product photos), sorted by
participants into groups they created and labelled themselves. From a study of lay
perceptions of food environmental impact.

## Source

Fletcher, D., Long, G., Lukinova, E., Harvey, J., Parkes, J., Ogunbode, C., Goulding, J.,
& Spence, A. (2025). Dimensions underlying public perceptions and misperceptions of food's
environmental impact. *Journal of Cleaner Production*, 531, 146938.
https://doi.org/10.1016/j.jclepro.2025.146938 (open access, CC BY 4.0)

Materials, data and analysis code: https://osf.io/54ncz/ (preregistration: https://osf.io/96nxr).
The OSF project is licensed CC BY 4.0, so redistribution here is fine with attribution.

`food_open_sort.csv` has one row per participant x card:

- `participant_id`: participant identifier from the original study
- `card`: product name
- `group_id`: the participant's group number (arbitrary order within participant)
- `group_label`: the participant's own label for that group (whitespace trimmed)

168 participants, after the original study's exclusions (duplicates, not in Qualtrics,
failed attention check). 166 sorted all 44 cards; two sorted 39 and 35.

Derived from the `Sorting_Data` sheet of the original `Linked Dataset.xlsx` (JSON column).
Demographics and self-report measures are deliberately not included here.
