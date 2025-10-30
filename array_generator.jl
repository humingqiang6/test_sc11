# Script Julia para criar um array multidimensional e salvá-lo com nome aleatório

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
