# Slide 20: SUBTOTAL with filters

**Stop doing:** SUM adding hidden rows

**Practice file:** `Practice.xlsx`, sheet S20

## Steps
1. In E10 type =SUBTOTAL(109,E2:E7)
2. Select A1:E7 → Data → Filter.
3. Filter City to Pune.

## Expected result
E10 = 3600. SUM in E8 stays 14000.

## Common mistake
Expecting SUM to follow the filter.

## Challenge
Filter Jaipur instead.

<details><summary>Answer</summary>

E10 → 6800

</details>
