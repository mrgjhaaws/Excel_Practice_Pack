# Slide 30: Record or run a macro

**Stop doing:** Repeating the same clicks daily

**Practice file:** `Practice.xlsx`, sheet S30

## Steps
1. Save the workbook as .xlsm.
2. Alt+F11 → File → Import File → resources/FormatHeader.bas
3. Back in Excel press Alt+F8 → FormatHeader → Run.

## Expected result
Row 1 A:E becomes bold white on green; columns autofit.

## Common mistake
Saving as .xlsx drops the macro. Enable macros only from sources you trust.

## Challenge
Also make the Total row bold.

<details><summary>Answer</summary>

Add: ActiveSheet.Range("D8:E8").Font.Bold = True

</details>
