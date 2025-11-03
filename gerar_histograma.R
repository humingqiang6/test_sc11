# Função para gerar um histograma e salvar em um arquivo com nome aleatório
gerar_histograma_aleatorio <- function(dados = NULL, n = 100, titulo = "Histograma", 
                                     caminho_saida = ".", extensao = "png") {
  # Se não for fornecido um conjunto de dados, gerar dados aleatórios normais
  if (is.null(dados)) {
    dados <- rnorm(n)
  }
  
  # Gerar um nome de arquivo aleatório
  nome_arquivo <- paste(sample(c(letters, LETTERS, 0:9), 10), collapse = "")
  caminho_completo <- paste0(caminho_saida, "/", nome_arquivo, ".", extensao)
  
  # Salvar o histograma no formato especificado
  if (extensao == "png") {
    png(caminho_completo, width = 800, height = 600)
  } else if (extensao == "pdf") {
    pdf(caminho_completo, width = 8, height = 6)
  } else if (extensao == "jpeg" || extensao == "jpg") {
    jpeg(caminho_completo, width = 800, height = 600)
  } else {
    stop("Extensão não suportada. Use 'png', 'pdf', 'jpeg' ou 'jpg'.")
  }
  
  # Criar o histograma
  hist(dados, 
       main = titulo,
       xlab = "Valores",
       ylab = "Frequência",
       col = "lightblue",
       border = "black")
  
  # Fechar o dispositivo de gravação
  dev.off()
  
  # Retornar o nome do arquivo gerado
  cat("Histograma salvo em:", caminho_completo, "\n")
  return(caminho_completo)
}

# Exemplo de uso:
# gerar_histograma_aleatorio()
# gerar_histograma_aleatorio(dados = runif(200, min=0, max=100), titulo = "Exemplo de Histograma", extensao = "pdf")