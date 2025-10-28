// F# program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; -5; -3; 15; 20; 25]

// Function to filter positive numbers
let positiveNumbers = List.filter (fun x -> x > 0) numbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = 
    if List.length numbers > 0 then
        (float (List.sum numbers)) / (float (List.length numbers))
    else
        0.0

// Function to find the maximum value
let maxValue = List.max numbers

// Function to find the minimum value
let minValue = List.min numbers

// Function to count even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
let evenCount = List.length evenNumbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Positive numbers: %A" positiveNumbers
printfn "Squared numbers: %A" squaredNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum value: %d" maxValue
printfn "Minimum value: %d" minValue
printfn "Even numbers: %A" evenNumbers
printfn "Count of even numbers: %d" evenCount

// Additional processing: Calculate the sum of squares of positive numbers
let sumOfPositiveSquares = 
    numbers
    |> List.filter (fun x -> x > 0)
    |> List.map (fun x -> x * x)
    |> List.sum

printfn "Sum of squares of positive numbers: %d" sumOfPositiveSquares