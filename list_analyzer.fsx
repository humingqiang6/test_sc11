// Advanced F# program for processing a list of numbers with various operations

open System

// Generate a random list of numbers for processing
let random = Random()
let randomNumbers = [for i in 1..20 -> random.Next(-50, 51)]

printfn "Generated random numbers: %A" randomNumbers

// Function to calculate the median
let median lst =
    let sorted = List.sort lst
    let len = List.length sorted
    if len % 2 = 1 then
        sorted.[len / 2]
    else
        let mid1 = sorted.[(len / 2) - 1]
        let mid2 = sorted.[len / 2]
        (mid1 + mid2) / 2

// Function to calculate standard deviation
let stdDev lst =
    let mean = List.average (List.map float lst)
    let variance = lst |> List.map (fun x -> (float x - mean) ** 2.0) |> List.average
    sqrt variance

// Function to find all prime numbers in the list
let isPrime n =
    if n < 2 then false
    else
        let rec check i =
            if i * i > abs n then true
            elif n % i = 0 then false
            else check (i + 1)
        check 2

let primes = List.filter isPrime randomNumbers

// Group numbers by sign (positive, negative, zero)
let positiveNums = List.filter (fun x -> x > 0) randomNumbers
let negativeNums = List.filter (fun x -> x < 0) randomNumbers
let zeroNums = List.filter (fun x -> x = 0) randomNumbers

// Calculate running sum
let runningSum = 
    randomNumbers
    |> List.scan (+) 0
    |> List.tail  // Remove the initial 0

// Find numbers that are perfect squares
let isPerfectSquare n =
    let root = int(sqrt(float(abs n)))
    root * root = abs n

let perfectSquares = List.filter isPerfectSquare randomNumbers

// Results
printfn "\n--- Analysis Results ---"
printfn "Positive numbers: %A (count: %d)" positiveNums (List.length positiveNums)
printfn "Negative numbers: %A (count: %d)" negativeNums (List.length negativeNums)
printfn "Zero values: %A (count: %d)" zeroNums (List.length zeroNums)
printfn "Prime numbers: %A" primes
printfn "Perfect squares: %A" perfectSquares
printfn "Median: %d" (median randomNumbers)
printfn "Standard deviation: %.2f" (stdDev randomNumbers)
printfn "Running sum: %A" runningSum

// Create a summary statistics record
type SummaryStats = {
    Count: int
    Sum: int
    Min: int
    Max: int
    Average: float
    Median: int
    StdDev: float
}

let stats = {
    Count = List.length randomNumbers
    Sum = List.sum randomNumbers
    Min = List.min randomNumbers
    Max = List.max randomNumbers
    Average = List.average (List.map float randomNumbers)
    Median = median randomNumbers
    StdDev = stdDev randomNumbers
}

printfn "\n--- Summary Statistics ---"
printfn "Count: %d" stats.Count
printfn "Sum: %d" stats.Sum
printfn "Min: %d" stats.Min
printfn "Max: %d" stats.Max
printfn "Average: %.2f" stats.Average
printfn "Median: %d" stats.Median
printfn "Std Dev: %.2f" stats.StdDev