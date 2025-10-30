# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data, output_dir = ".", ...) {
  # Carregar o pacote ggplot2 se estiver instalado, senão usar base R
  if (require(ggplot2)) {
    # Gerar histograma com ggplot2
    p <- ggplot(data.frame(x = data), aes(x = x)) +
      geom_histogram(bins = 30, fill = "lightblue", color = "black", ...) +
      labs(title = "Histograma", x = "Valor", y = "Frequência")
    
    # Gerar nome de arquivo aleatório
    filename <- tempfile(pattern = "histogram_", tmpdir = output_dir, fileext = ".png")
    
    # Salvar o gráfico
    ggsave(filename, plot = p, width = 8, height = 6)
    
    cat("Histograma salvo em:", filename, "\n")
    return(filename)
  } else {
    # Usar histograma básico do R
    # Gerar nome de arquivo aleatório
    filename <- tempfile(pattern = "histogram_", tmpdir = output_dir, fileext = ".png")
    
    # Abrir dispositivo PNG para salvar
    png(filename, width = 800, height = 600)
    
    # Criar histograma
    hist(data, main = "Histograma", xlab = "Valor", ylab = "Frequência", 
         col = "lightblue", border = "black", ...)
    
    # Fechar dispositivo
    dev.off()
    
    cat("Histograma salvo em:", filename, "\n")
    return(filename)
  }
}

# Exemplo de uso
# generate_histogram(rnorm(1000))