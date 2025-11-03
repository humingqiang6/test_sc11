' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative version that can handle multiple ranges
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim total As Double
    Dim i As Integer
    
    total = 0
    
    For i = LBound(ranges) To UBound(ranges)
        If TypeName(ranges(i)) = "Range" Then
            total = total + Application.WorksheetFunction.Sum(ranges(i))
        End If
    Next i
    
    SumMultipleRanges = total
End Function

' Example usage:
' =SumCells(A1:A10) - sums all cells in range A1 to A10
' =SumMultipleRanges(A1:A5, C1:C5) - sums both ranges