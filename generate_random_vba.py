import random
import string
import os

# VBA code content
vba_code = '''Sub FillCellsUsingLoops()
    Dim i As Integer
    Dim j As Integer
    
    ' Loop through rows 1 to 10
    For i = 1 To 10
        ' Loop through columns 1 to 5 (A to E)
        For j = 1 To 5
            ' Fill each cell with a value based on row and column
            Cells(i, j).Value = "Row " & i & ", Col " & j
        Next j
    Next i
    
    ' Optional: Add some formatting
    With Range("A1:E10")
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200)
    End With
    
    MsgBox "Cells filled successfully using loops!"
End Sub

' Alternative example with numbers
Sub FillNumericCells()
    Dim i As Integer
    Dim j As Integer
    Dim value As Integer
    
    value = 1
    ' Loop through rows 1 to 10
    For i = 1 To 10
        ' Loop through columns 1 to 5 (A to E)
        For j = 1 To 5
            ' Fill each cell with an incrementing number
            Cells(i, j).Value = value
            value = value + 1
        Next j
    Next i
    
    MsgBox "Numeric cells filled successfully!"
End Sub

' Example with conditional filling
Sub FillConditionalCells()
    Dim i As Integer
    Dim j As Integer
    
    ' Loop through rows 1 to 10
    For i = 1 To 10
        ' Loop through columns 1 to 5 (A to E)
        For j = 1 To 5
            ' Fill with different values based on conditions
            If i Mod 2 = 0 Then
                ' Even rows
                Cells(i, j).Value = "Even Row: " & i
            Else
                ' Odd rows
                Cells(i, j).Value = "Odd Row: " & i
            End If
        Next j
    Next i
    
    MsgBox "Conditionally filled cells completed!"
End Sub'''

# Generate a random name for the VBA file
def generate_random_name():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.vba"

# Generate random filename
random_filename = generate_random_name()

# Write the VBA code to the randomly named file
with open(random_filename, 'w') as file:
    file.write(vba_code)

print(f"VBA code saved to: {random_filename}")