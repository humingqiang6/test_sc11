' VBA function to calculate the sum of cells
Function CalculateSum(inputRange As Range) As Double
    ' This function calculates the sum of all numeric values in the input range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add to total if it's numeric
    For Each cell In inputRange
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    CalculateSum = total
End Function

' Alternative function using built-in Sum function
Function SimpleSum(rng As Range) As Double
    SimpleSum = Application.WorksheetFunction.Sum(rng)
End Function

' Function to sum cells based on a condition
Function ConditionalSum(dataRange As Range, conditionRange As Range, condition As Variant) As Double
    Dim i As Integer
    Dim total As Double
    
    total = 0
    
    For i = 1 To dataRange.Rows.Count
        If conditionRange.Cells(i, 1).Value = condition Then
            total = total + dataRange.Cells(i, 1).Value
        End If
    Next i
    
    ConditionalSum = total
End Function