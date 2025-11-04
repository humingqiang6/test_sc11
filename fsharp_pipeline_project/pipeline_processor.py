import uuid
import os
from typing import List

def process_and_save_data(data: List[str]) -> str:
    """
    Função que demonstra o uso de pipeline para processar dados e salvar em arquivo com nome aleatório.
    Usa uma abordagem funcional similar ao pipeline do F#.
    """
    # Aplicar transformações usando uma abordagem de pipeline com uma função auxiliar
    def pipe(value, *functions):
        for function in functions:
            value = function(value)
        return value
    
    # Definir as funções de transformação
    to_upper = lambda lst: [s.upper() for s in lst]
    filter_empty = lambda lst: [s for s in lst if len(s) > 0]
    add_prefix = lambda lst: [f"Processed: {s}" for s in lst]
    
    # Aplicar transformações em sequência (pipeline)
    processed_data = pipe(data, to_upper, filter_empty, add_prefix)
    
    # Gerar nome aleatório para o arquivo
    random_filename = f"{str(uuid.uuid4())}.txt"
    
    # Salvar os dados processados no arquivo
    content = "\n".join(processed_data)
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(content)
    
    return random_filename

# Alternativa Python sem usar o operador pipe (já que Python não tem pipe nativo como F#)
def process_and_save_data_pythonic(data: List[str]) -> str:
    """
    Versão Pythonica da função, sem usar o operador pipe que não existe nativamente em Python.
    """
    # Converter para maiúsculas
    result = [s.upper() for s in data]
    # Filtrar strings vazias
    result = [s for s in result if len(s) > 0]
    # Adicionar prefixo
    result = [f"Processed: {s}" for s in result]
    
    # Gerar nome aleatório para o arquivo
    random_filename = f"{str(uuid.uuid4())}.txt"
    
    # Salvar os dados processados no arquivo
    content = "\n".join(result)
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(content)
    
    return random_filename

# Exemplo de uso
if __name__ == "__main__":
    sample_data = ["hello", "world", "fsharp", "pipeline", "", "example"]
    saved_filename = process_and_save_data_pythonic(sample_data)
    print(f"Dados processados e salvos no arquivo: {saved_filename}")
    
    # Mostrar conteúdo do arquivo salvo
    with open(saved_filename, 'r', encoding='utf-8') as f:
        print("Conteúdo do arquivo:")
        print(f.read())