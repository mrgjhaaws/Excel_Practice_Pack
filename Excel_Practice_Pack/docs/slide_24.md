# Slide 24: Calculated field

**Stop doing:** Helper columns in source data

**Practice file:** `Practice.xlsx`, sheet S24

## Steps
1. Create the PivotTable from slide 23.
2. PivotTable Analyze → Fields, Items & Sets → Calculated Field.
3. Name: Tax, Formula: =Amount*18%

## Expected result
Delhi 648, Jaipur 1224, Pune 648, total 2520

## Common mistake
Calculated fields work on summed values.

## Challenge
Add a field for Amount plus tax.

<details><summary>Answer</summary>

=Amount*1.18 → total 16520

</details>
