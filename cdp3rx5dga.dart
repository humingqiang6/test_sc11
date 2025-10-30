class Pessoa {
  String nome;
  int idade;
  String? endereco;

  // Construtor padrão
  Pessoa(this.nome, this.idade, {this.endereco});

  // Construtor nomeado
  Pessoa.comEndereco(this.nome, this.idade, this.endereco);

  // Outro construtor nomeado
  Pessoa.anonima(this.idade) : nome = "Anônimo", endereco = "Desconhecido";

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, endereco: $endereco)';
  }
}

void main() {
  // Usando o construtor nomeado
  var pessoa1 = Pessoa.comEndereco("João", 30, "Rua A, 123");
  print(pessoa1);

  // Usando outro construtor nomeado
  var pessoa2 = Pessoa.anonima(25);
  print(pessoa2);

  // Usando o construtor padrão
  var pessoa3 = Pessoa("Maria", 28, endereco: "Rua B, 456");
  print(pessoa3);
}