import random
import os

def main():
    # Crear un vector (lista en Python) y añadir elementos
    vector = []
    vector.append(1)
    vector.append(2)
    vector.append(3)
    vector.append(4)
    vector.append(5)
    
    # Mostrar los elementos del vector
    print("Elementos del vector:")
    for i, elemento in enumerate(vector):
        print(f"Índice {i}: {elemento}")
    
    # Generar un nombre de archivo aleatorio
    nombre_archivo = f"vector_datos_{random.randint(10000, 99999)}.txt"
    
    # Guardar el vector en el archivo
    with open(nombre_archivo, 'w') as archivo:
        archivo.write("Elementos del vector:\n")
        for i, elemento in enumerate(vector):
            archivo.write(f"Índice {i}: {elemento}\n")
    
    print(f"Vector guardado en el archivo: {nombre_archivo}")

if __name__ == "__main__":
    main()