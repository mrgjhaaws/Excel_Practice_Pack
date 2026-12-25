# Slide 5: Convert text to numbers

**Stop doing:** SUM ignores numbers stored as text

**Practice file:** `Practice.xlsx`, sheet S05

## Steps
1. Look at G2:G5: the values are text, so G6 shows 0.
2. Select G2:G5, click the warning icon, choose Convert to Number.

## Expected result
G6 changes from 0 to 1000.

## Common mistake
Changing the cell format to Number alone does not convert existing text.

## Challenge
Convert with a formula instead.

<details><summary>Answer</summary>

In H2: =VALUE(G2), copy to H5, then =SUM(H2:H5) → 1000

</details>
