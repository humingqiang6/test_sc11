open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let randomId = random.Next(100000, 999999) // Generate a random number between 100000 and 999999
    let timestamp = DateTime.Now.ToString("yyyyMMddHHmmss")
    sprintf "output_%s_%d%s" timestamp randomId extension

// Example function to process data using pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)                    // Double each element
    |> List.filter (fun x -> x > 10)               // Keep only values greater than 10
    |> List.sort                                     // Sort the values
    |> List.rev                                      // Reverse the order
    |> List.take 5                                   // Take only first 5 elements

// Function to save processed data to a randomly named file
let saveToRandomFile data =
    let fileName = generateRandomFileName ".txt"
    let content = 
        data 
        |> List.map string 
        |> String.concat "\n"
    
    File.WriteAllText(fileName, content)
    printfn "Data saved to file: %s" fileName
    fileName

// Example usage
let sampleData = [1; 3; 5; 7; 9; 11; 13; 15; 17; 19; 20; 25; 30]

let processedData = 
    sampleData
    |> processData

let fileName = saveToRandomFile processedData

printfn "Original data: %A" sampleData
printfn "Processed data: %A" processedData
printfn "File name: %s" fileName