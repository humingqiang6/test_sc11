import numpy as np
import os

# Listar arquivos .npy no diretório atual
npy_files = [f for f in os.listdir('.') if f.endswith('.npy')]

if npy_files:
    # Pegar o primeiro arquivo .npy encontrado
    filename = npy_files[0]
    print(f"Carregando array do arquivo: {filename}")
    
    # Carregar o array
    loaded_array = np.load(filename)
    
    print("Array carregado:")
    print(loaded_array)
    print(f"Formato do array: {loaded_array.shape}")
else:
    print("Nenhum arquivo .npy encontrado no diretório atual")