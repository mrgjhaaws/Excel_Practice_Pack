# Slide 13: PMT for EMI

**Stop doing:** Dividing the loan by the months

**Practice file:** `Practice.xlsx`, sheet S13

## Steps
1. Loan 100000 in H1, yearly rate 12% in H2, months 12 in H3.
2. In H4 type =PMT(H2/12,H3,-H1)

## Expected result
H4 ≈ 8884.88

## Common mistake
Using the yearly rate with monthly periods.

## Challenge
EMI for 24 months.

<details><summary>Answer</summary>

Change H3 to 24 → about 4707.35

</details>
