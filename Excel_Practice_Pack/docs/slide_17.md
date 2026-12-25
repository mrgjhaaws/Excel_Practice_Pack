# Slide 17: Trace and fix errors

**Stop doing:** Panicking at an error

**Practice file:** `Practice.xlsx`, sheet S17

## Steps
1. G2 has =E2/G1 and G1 is empty, so it shows #DIV/0!.
2. Select G2 → Formulas → Trace Precedents.
3. Type 100 in G1.

## Expected result
G2 changes to 4.

## Common mistake
Hiding every error with IFERROR can hide real mistakes.

## Challenge
Show 0 while G1 is empty.

<details><summary>Answer</summary>

=IFERROR(E2/G1,0)

</details>
