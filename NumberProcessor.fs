namespace NumberProcessing

open System
open System.IO

module NumberProcessor =
    // Function to generate a random filename
    let generateRandomFileName extension =
        let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        let random = Random()
        let randomString = 
            [|1..10|] 
            |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
            |> System.String
        sprintf "%s%s" randomString extension

    // Function to process a list of numbers
    let processNumbers numbers =
        let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
        let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
        let sum = List.sum numbers
        let average = List.averageBy float numbers
        let max = List.max numbers
        let min = List.min numbers
        let sorted = List.sort numbers
        
        (evenNumbers, oddNumbers, sum, average, max, min, sorted)

    // Main execution function
    let run() =
        let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]
        let (evenNums, oddNums, sum, avg, maxVal, minVal, sortedList) = processNumbers numbers

        // Format results as a string
        let results = 
            sprintf "List Processing Results\n====================\nOriginal List: %A\nEven Numbers: %A\nOdd Numbers: %A\nSum: %d\nAverage: %.2f\nMaximum: %d\nMinimum: %d\nSorted: %A\n" 
                numbers evenNums oddNums sum avg maxVal minVal sortedList

        // Generate random filename and save results
        let randomFileName = generateRandomFileName ".txt"
        File.WriteAllText(randomFileName, results)

        printfn "Processing complete!"
        printfn "Results saved to: %s" randomFileName
        printfn "%s" results

    // Entry point for the program
    [<EntryPoint>]
    let main argv =
        run()
        0