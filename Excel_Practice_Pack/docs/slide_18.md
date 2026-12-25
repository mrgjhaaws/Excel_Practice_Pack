# Slide 18: Unique records

**Stop doing:** Deleting duplicates by eye

**Practice file:** `Practice.xlsx`, sheet S18

## Steps
1. The list in G1:G9 has repeated names.
2. Data → Advanced → Copy to another location.
3. List range G1:G9, Copy to I1, tick Unique records only.

## Expected result
6 unique items in I2:I7.

## Common mistake
Filter in place only hides duplicates.

## Challenge
Count the unique items.

<details><summary>Answer</summary>

=COUNTA(I2:I7) → 6

</details>
