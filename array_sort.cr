# Crear un array con elementos aleatorios
array = [5, 2, 8, 1, 9]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_name = "output_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(random_name, sorted_array.join(", ") + "\n")

puts "Array ordenado guardado en: #{random_name}"