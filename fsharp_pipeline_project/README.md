# Demonstração de Pipeline F#

Este projeto contém exemplos de como usar o operador de pipeline (|>) do F# para processar dados e salvar em um arquivo com nome aleatório.

## Arquivos

- `PipelineProcessor.fs` - Código F# que demonstra o uso de pipeline para processar dados
- `pipeline_processor.py` - Implementação equivalente em Python para demonstração

## Conceito de Pipeline no F#

O operador `|>` no F# permite encadear funções de forma funcional, onde o resultado da função anterior é passado como último argumento para a próxima função. Por exemplo:

```fsharp
let result = 
    data
    |> List.map (fun s -> s.ToUpper())
    |> List.filter (fun s -> s.Length > 0)
    |> List.map (fun s -> sprintf "Processed: %s" s)
```

Essa abordagem permite criar transformações de dados de forma clara e concisa, onde cada etapa do processamento é explicitamente definida.

## Execução

Como o ambiente atual não tem o F# instalado, a implementação em Python demonstra o mesmo conceito funcional usando uma função auxiliar `pipe` para simular o comportamento do operador `|>` do F#.