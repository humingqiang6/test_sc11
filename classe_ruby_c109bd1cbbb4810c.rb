# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Algum som genérico"
  end

  def descricao
    "Este é um animal chamado #{@nome}"
  end
end

# Classe derivada que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "Au au!"
  end

  # Método sobrescrito que também usa super para estender o comportamento original
  def descricao
    super + " e é um cachorro da raça #{@raca}"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.descricao
puts cachorro.fazer_som