# Slide 10: IF function

**Stop doing:** Writing Yes/No by looking

**Practice file:** `Practice.xlsx`, sheet S10

## Steps
1. In F2 type =IF(E2>2000,"High","Low")
2. Copy down to F7.

## Expected result
Low, Low, High, Low, High, High

## Common mistake
Text inside a formula needs double quotes.

## Challenge
Mark Qty of 10 or more as Bulk, else Single.

<details><summary>Answer</summary>

=IF(C2>=10,"Bulk","Single") → 3 Bulk rows

</details>
