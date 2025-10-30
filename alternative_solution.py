import numpy as np
import random
import string
from pathlib import Path

# Criando um array multidimensional (3x3x2)
array_3d = np.random.randint(1, 101, size=(3, 3, 2))

# Gerando um nome de arquivo aleatório
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.npy"

# Salvando o array
np.save(filename, array_3d)

print(f"Array multidimensional salvo no arquivo: {filename}")
print("Conteúdo do array:")
print(array_3d)

# Criando também um arquivo .jl com o código original para o usuário
julia_code = '''# Script Julia para criar um array multidimensional e salvá-lo com nome aleatório

# Criando um array multidimensional (3x3x2)
array_3d = Array{Int64, 3}(undef, 3, 3, 2)
for i in 1:3
    for j in 1:3
        for k in 1:2
            array_3d[i, j, k] = rand(1:100)
        end
    end
end

# Gerando um nome de arquivo aleatório
random_name = tempname()

# Salvando o array
using JLD
save(random_name * ".jld", "array_3d", array_3d)

println("Array multidimensional salvo no arquivo: ", random_name * ".jld")
println("Conteúdo do array:")
display(array_3d)
'''

with open("array_generator.jl", "w") as f:
    f.write(julia_code)

print("\nCódigo Julia também foi salvo em 'array_generator.jl' para uso futuro.")