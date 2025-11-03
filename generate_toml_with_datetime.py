import tomli_w
import datetime
import random
import string

# Criar um dicionário com um valor datetime no formato ISO 8601 (recomendado para TOML)
data = {
    "config": {
        "timestamp": datetime.datetime.now().isoformat()
    }
}

# Gerar um nome de arquivo aleatório
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.toml'

# Escrever o conteúdo no arquivo TOML
with open(random_filename, 'wb') as f:
    tomli_w.dump(data, f)

print(f"Arquivo TOML criado com nome: {random_filename}")
print(f"Conteúdo do arquivo:\n{tomli_w.dumps(data)}")