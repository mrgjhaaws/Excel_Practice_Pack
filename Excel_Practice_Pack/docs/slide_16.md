# Slide 16: Date calculation

**Stop doing:** Counting days on a calendar

**Practice file:** `Practice.xlsx`, sheet S16

## Steps
1. In G2 type =DATE(2027,1,1)-DATE(2026,12,25)
2. Format as General.

## Expected result
G2 = 7

## Common mistake
A date format shows the result as a date.

## Challenge
Days from 1 Jan 2027 to 31 Jan 2027.

<details><summary>Answer</summary>

=DATE(2027,1,31)-DATE(2027,1,1) → 30

</details>
