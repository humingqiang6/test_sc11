open System
open System.IO

// Função que demonstra o uso de pipeline para processar dados e salvar em arquivo com nome aleatório
let processAndSaveData (data: string list) =
    data
    |> List.map (fun s -> s.ToUpper())  // Converter para maiúsculas
    |> List.filter (fun s -> s.Length > 0)  // Filtrar strings vazias
    |> List.map (fun s -> sprintf "Processed: %s" s)  // Adicionar prefixo
    |> fun processedData ->
        let fileName = Path.GetRandomFileName() + ".txt"  // Gerar nome aleatório
        let content = String.concat Environment.NewLine processedData
        File.WriteAllText(fileName, content)
        fileName  // Retornar o nome do arquivo

// Exemplo de uso
let sampleData = ["hello"; "world"; "fsharp"; "pipeline"; ""; "example"]
let savedFileName = processAndSaveData sampleData
printfn "Dados processados e salvos no arquivo: %s" savedFileName