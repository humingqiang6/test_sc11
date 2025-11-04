import toml
import datetime
import random
import string

# Gerar nome aleatório para o arquivo
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.toml"

# Criar dados com datetime
data = {
    'config_time': datetime.datetime.now().isoformat()
}

# Escrever no arquivo TOML
with open(filename, 'w') as f:
    toml.dump(data, f)

print(f"Arquivo TOML criado: {filename}")
print(f"Conteúdo: {data}")