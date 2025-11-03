#!/bin/bash

# Função para verificar se um número é par
eh_par() {
    local numero=$1
    
    # Verifica se o número foi fornecido
    if [ -z "$numero" ]; then
        echo "Erro: Nenhum número fornecido"
        return 1
    fi
    
    # Verifica se o número é um inteiro
    if ! [[ "$numero" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$numero' não é um número inteiro"
        return 1
    fi
    
    # Verifica se o número é par usando o operador módulo
    if [ $((numero % 2)) -eq 0 ]; then
        echo "Verdadeiro: $numero é par"
        return 0
    else
        echo "Falso: $numero é ímpar"
        return 1
    fi
}

# Exemplo de uso (opcional - pode ser removido)
# if [ $# -eq 1 ]; then
#     eh_par $1
# else
#     echo "Uso: eh_par <número>"
# fi