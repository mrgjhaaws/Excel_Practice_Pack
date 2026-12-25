# Excel Stop Doing This: Practice Pack

- `Practice.xlsx`: exercises, one sheet per slide (2 to 30)
- `Solutions.xlsx`: finished examples. PivotTables (23, 24) and Subtotal (21) are shown as formula check totals; build the real feature yourself. Slides 29 and 30 use the files in `resources/`.
- `docs/`: one guide per slide
- `All_Slides_Guide.md`: every guide in one file

Menu paths are for Windows Excel; labels vary by version.

---

# Slide 1: Hook

**Goal:** Introduce the 29 habits to drop.

**Activity:** Before swiping, write down which tasks you still do by hand. Check again at slide 32.

---

# Slide 2: AutoFill a series

**Stop doing:** Typing Jan, Feb, Mar one by one

**Practice file:** `Practice.xlsx`, sheet S02

## Steps
1. Type Jan in G2.
2. Drag the fill handle (small square at the bottom right) down to G13.

## Expected result
G2:G13 shows Jan to Dec.

## Common mistake
Dragging the cell border moves the cell instead of filling.

## Challenge
Fill 5, 10, 15 ... up to 50.

<details><summary>Answer</summary>

Type 5 and 10, select both, drag down 8 more cells.

</details>

---

# Slide 3: Dropdown list

**Stop doing:** Pune, pune, Puna in one column

**Practice file:** `Practice.xlsx`, sheet S03

## Steps
1. Select B2:B7.
2. Data → Data Validation → Allow: List.
3. Source: Pune,Delhi,Jaipur → OK.

## Expected result
Each City cell has a dropdown; other names are rejected.

## Common mistake
Pasting over a cell can remove its validation.

## Challenge
Add Mumbai to the list.

<details><summary>Answer</summary>

Source: Pune,Delhi,Jaipur,Mumbai

</details>

---

# Slide 4: Number entry rules

**Stop doing:** Qty entered as -5 or 'ten'

**Practice file:** `Practice.xlsx`, sheet S04

## Steps
1. Select C2:C7.
2. Data → Data Validation → Whole number → greater than 0.
3. Add an error message on the Error Alert tab.
4. Try typing -5.

## Expected result
Excel refuses -5 and text.

## Common mistake
Old wrong values are not removed. Use Circle Invalid Data to find them.

## Challenge
Allow only 1 to 100.

<details><summary>Answer</summary>

Whole number, between, 1 and 100.

</details>

---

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

---

# Slide 6: Transpose rows and columns

**Stop doing:** Retyping a row as a column

**Practice file:** `Practice.xlsx`, sheet S06

## Steps
1. Copy A1:E1.
2. Click G2.
3. Paste Special → Transpose → OK.

## Expected result
G2:G6 shows Item, City, Qty, Rate, Amount.

## Common mistake
Paste area overlapping the copied area gives an error.

## Challenge
Transpose A1:E7 to A11.

<details><summary>Answer</summary>

Copy A1:E7, click A11, Paste Special → Transpose.

</details>

---

# Slide 7: Styles and Format Painter

**Stop doing:** Formatting every cell by hand

**Practice file:** `Practice.xlsx`, sheet S07

## Steps
1. Make A1 bold with a green fill and white text.
2. Home → Cell Styles → New Cell Style, name it Header.
3. Apply Header to other headings, or use Format Painter.

## Expected result
All headings look identical.

## Common mistake
A single click on Format Painter works once; double-click to reuse it.

## Challenge
Apply the same look to D8:E8.

<details><summary>Answer</summary>

Select D8:E8 → Cell Styles → Header

</details>

---

# Slide 8: Conditional Formatting

**Stop doing:** Colouring big numbers by hand

**Practice file:** `Practice.xlsx`, sheet S08

## Steps
1. Select E2:E7.
2. Home → Conditional Formatting → Highlight Cells Rules → Greater Than.
3. Enter 2000 → OK.

## Expected result
E4 (3200), E6 (2100) and E7 (5000) are highlighted.

## Common mistake
Including E8 highlights the total too.

## Challenge
Highlight Qty below 5.

<details><summary>Answer</summary>

Select C2:C7 → Less Than → 5. Result: C4, C6, C7

</details>

---

# Slide 9: Named cells

**Stop doing:** Unreadable addresses in formulas

**Practice file:** `Practice.xlsx`, sheet S09

## Steps
1. F1 holds 18%.
2. Click F1, type TaxRate in the Name Box, press Enter.
3. In G2 type =E8*TaxRate.

## Expected result
G2 = 2520

## Common mistake
Names cannot contain spaces.

## Challenge
Tax on the Bag amount only.

<details><summary>Answer</summary>

=E4*TaxRate → 576

</details>

---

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

---

# Slide 11: SUMIF

**Stop doing:** Filtering and adding on a calculator

**Practice file:** `Practice.xlsx`, sheet S11

## Steps
1. In G2 type =SUMIF(B2:B7,"Jaipur",E2:E7)

## Expected result
G2 = 6800

## Common mistake
The two ranges must be the same size.

## Challenge
Total for Pune.

<details><summary>Answer</summary>

=SUMIF(B2:B7,"Pune",E2:E7) → 3600

</details>

---

# Slide 12: LARGE function

**Stop doing:** Sorting just to find the second highest

**Practice file:** `Practice.xlsx`, sheet S12

## Steps
1. In G2 type =LARGE(E2:E7,2)

## Expected result
G2 = 3200

## Common mistake
The second argument is the rank, not a value.

## Challenge
Second smallest amount.

<details><summary>Answer</summary>

=SMALL(E2:E7,2) → 1500

</details>

---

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

---

# Slide 14: IRR

**Stop doing:** Adding up returns and ignoring time

**Practice file:** `Practice.xlsx`, sheet S14

## Steps
1. G1:G4 holds -10000, 4000, 4000, 4000.
2. In H1 type =IRR(G1:G4) and format as %.

## Expected result
H1 ≈ 9.70%

## Common mistake
The investment must be negative.

## Challenge
Returns of 5000 each year.

<details><summary>Answer</summary>

Change G2:G4 to 5000 → about 23.38%

</details>

---

# Slide 15: Time calculation

**Stop doing:** Counting hours on fingers

**Practice file:** `Practice.xlsx`, sheet S15

## Steps
1. A11 has 09:30 and B11 has 18:15.
2. In C11 type =(B11-A11)*24 and format as Number.

## Expected result
C11 = 8.75

## Common mistake
Leaving the Time format shows a clock time instead of 8.75.

## Challenge
Hours from 10:00 to 17:30.

<details><summary>Answer</summary>

7.5

</details>

---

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

---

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

---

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

---

# Slide 19: Multi-level sort

**Stop doing:** Sorting one column and losing order

**Practice file:** `Practice.xlsx`, sheet S19

## Steps
1. Select A1:E7.
2. Data → Sort → City, A to Z.
3. Add Level → Amount, Largest to Smallest.

## Expected result
Lamp, Notebook, Chair, Bottle, Bag, Pen

## Common mistake
Including the Total row in the sort.

## Challenge
Sort by Qty, largest first.

<details><summary>Answer</summary>

Pen, Notebook, Bottle, Bag, Lamp, Chair

</details>

---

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

---

# Slide 21: Automatic subtotals

**Stop doing:** City totals by calculator

**Practice file:** `Practice.xlsx`, sheet S21

## Steps
1. Delete the Total row (row 8).
2. Sort A1:E7 by City.
3. Data → Subtotal → At each change in City → Sum → Amount.

## Expected result
Delhi 3600, Jaipur 6800, Pune 3600, Grand Total 14000

## Common mistake
Skipping the sort gives repeated city groups.

## Challenge
Subtotal Qty instead.

<details><summary>Answer</summary>

Delhi 28, Jaipur 14, Pune 44, total 86

</details>

---

# Slide 22: Excel Table

**Stop doing:** New rows left out of formulas

**Practice file:** `Practice.xlsx`, sheet S22

## Steps
1. Delete the Total row.
2. Click in the data → Ctrl+T → OK.
3. Type Eraser, Delhi, 10, 5 in row 8.
4. Turn on Table Design → Total Row.

## Expected result
Table grows; total becomes 14050.

## Common mistake
Leaving a blank row between data and the new entry.

## Challenge
Add Ruler, Pune, 5, 20.

<details><summary>Answer</summary>

Total → 14150

</details>

---

# Slide 23: PivotTable

**Stop doing:** A formula for every city

**Practice file:** `Practice.xlsx`, sheet S23

## Steps
1. Select A1:E7 → Insert → PivotTable.
2. City in Rows, Amount in Values.

## Expected result
Delhi 3600, Jaipur 6800, Pune 3600, Grand Total 14000

## Common mistake
Forgetting Refresh after data changes.

## Challenge
Show Qty by City.

<details><summary>Answer</summary>

Delhi 28, Jaipur 14, Pune 44

</details>

---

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

---

# Slide 25: Goal Seek

**Stop doing:** Changing Qty again and again

**Practice file:** `Practice.xlsx`, sheet S25

## Steps
1. Data → What-If Analysis → Goal Seek.
2. Set cell: E8. To value: 18000. By changing cell: C4.

## Expected result
C4 = 9

## Common mistake
The set cell must contain a formula.

## Challenge
Start again with C4 = 4. Reach 19000 by changing C7.

<details><summary>Answer</summary>

C7 = 4

</details>

---

# Slide 26: Chart

**Stop doing:** Showing long lists of numbers

**Practice file:** `Practice.xlsx`, sheet S26

## Steps
1. Select A1:A7, hold Ctrl, select E1:E7.
2. Insert → Column chart.
3. Add the title: Sales by Item.

## Expected result
Six columns; Chair is the tallest.

## Common mistake
Selecting the Total row dwarfs the other columns.

## Challenge
Make a pie chart of the same data.

<details><summary>Answer</summary>

Insert → Pie. Chair is about 36%

</details>

---

# Slide 27: Consolidate

**Stop doing:** Copy-pasting monthly sheets

**Practice file:** `Practice.xlsx`, sheet S27 with sheets Jan, Feb, Mar

## Steps
1. Open sheets Jan, Feb, Mar.
2. On sheet S27 click A1 → Data → Consolidate → Sum.
3. Add A1:B3 from each month.
4. Tick Top row and Left column → OK.

## Expected result
Pen 1200, Bag 7200

## Common mistake
Missing the Left column tick adds by position only.

## Challenge
Find the average instead.

<details><summary>Answer</summary>

Function: Average → Pen 400, Bag 2400

</details>

---

# Slide 28: Protect the sheet

**Stop doing:** Leaving formulas editable

**Practice file:** `Practice.xlsx`, sheet S28

## Steps
1. Select C2:D7 → Format Cells → Protection → untick Locked.
2. Review → Protect Sheet → OK.

## Expected result
Qty and Rate can be edited; Amount cannot.

## Common mistake
Treating sheet protection as strong security.

## Challenge
Also allow City to be edited.

<details><summary>Answer</summary>

Unprotect, unlock B2:B7, protect again.

</details>

---

# Slide 29: Import and Refresh

**Stop doing:** Copy-pasting the same data daily

**Practice file:** `Practice.xlsx`, sheet S29

## Steps
1. Data → From Text/CSV → resources/rates.csv → Load.
2. Change a price in the CSV and save.
3. Data → Refresh All.

## Expected result
The table shows the new price.

## Common mistake
Editing the loaded table: Refresh overwrites it. A web page works the same way through Data → From Web.

## Challenge
Add a new item to the CSV.

<details><summary>Answer</summary>

Refresh adds the new row.

</details>

---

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

---

# Slide 31: Cheat sheet

| Need | Tool | Slide |
|---|---|---|
| Typing Jan, Feb, Mar one by one | AutoFill a series | 2 |
| Pune, pune, Puna in one column | Dropdown list | 3 |
| Qty entered as -5 or 'ten' | Number entry rules | 4 |
| SUM ignores numbers stored as text | Convert text to numbers | 5 |
| Retyping a row as a column | Transpose rows and columns | 6 |
| Formatting every cell by hand | Styles and Format Painter | 7 |
| Colouring big numbers by hand | Conditional Formatting | 8 |
| Unreadable addresses in formulas | Named cells | 9 |
| Writing Yes/No by looking | IF function | 10 |
| Filtering and adding on a calculator | SUMIF | 11 |
| Sorting just to find the second highest | LARGE function | 12 |
| Dividing the loan by the months | PMT for EMI | 13 |
| Adding up returns and ignoring time | IRR | 14 |
| Counting hours on fingers | Time calculation | 15 |
| Counting days on a calendar | Date calculation | 16 |
| Panicking at an error | Trace and fix errors | 17 |
| Deleting duplicates by eye | Unique records | 18 |
| Sorting one column and losing order | Multi-level sort | 19 |
| SUM adding hidden rows | SUBTOTAL with filters | 20 |
| City totals by calculator | Automatic subtotals | 21 |
| New rows left out of formulas | Excel Table | 22 |
| A formula for every city | PivotTable | 23 |
| Helper columns in source data | Calculated field | 24 |
| Changing Qty again and again | Goal Seek | 25 |
| Showing long lists of numbers | Chart | 26 |
| Copy-pasting monthly sheets | Consolidate | 27 |
| Leaving formulas editable | Protect the sheet | 28 |
| Copy-pasting the same data daily | Import and Refresh | 29 |
| Repeating the same clicks daily | Record or run a macro | 30 |

---

# Slide 32: Self check

Tick each habit you have replaced:

- [ ] Slide 2: AutoFill a series
- [ ] Slide 3: Dropdown list
- [ ] Slide 4: Number entry rules
- [ ] Slide 5: Convert text to numbers
- [ ] Slide 6: Transpose rows and columns
- [ ] Slide 7: Styles and Format Painter
- [ ] Slide 8: Conditional Formatting
- [ ] Slide 9: Named cells
- [ ] Slide 10: IF function
- [ ] Slide 11: SUMIF
- [ ] Slide 12: LARGE function
- [ ] Slide 13: PMT for EMI
- [ ] Slide 14: IRR
- [ ] Slide 15: Time calculation
- [ ] Slide 16: Date calculation
- [ ] Slide 17: Trace and fix errors
- [ ] Slide 18: Unique records
- [ ] Slide 19: Multi-level sort
- [ ] Slide 20: SUBTOTAL with filters
- [ ] Slide 21: Automatic subtotals
- [ ] Slide 22: Excel Table
- [ ] Slide 23: PivotTable
- [ ] Slide 24: Calculated field
- [ ] Slide 25: Goal Seek
- [ ] Slide 26: Chart
- [ ] Slide 27: Consolidate
- [ ] Slide 28: Protect the sheet
- [ ] Slide 29: Import and Refresh
- [ ] Slide 30: Record or run a macro
