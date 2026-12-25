Sub FormatHeader()
    With ActiveSheet.Range("A1:E1")
        .Font.Bold = True
        .Font.Color = vbWhite
        .Interior.Color = RGB(33, 115, 70)
    End With
    ActiveSheet.Columns("A:E").AutoFit
End Sub
