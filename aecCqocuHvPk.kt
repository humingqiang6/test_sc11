/**
 * Classe selada que representa diferentes estados possíveis
 */
sealed class Estado {
    // Estado inicial
    object Inicial : Estado()
    
    // Estado de carregamento
    object Carregando : Estado()
    
    // Estado de sucesso com dados
    data class Sucesso(val dados: String) : Estado()
    
    // Estado de erro com mensagem
    data class Erro(val mensagem: String) : Estado()
    
    // Estado de autenticação
    object Autenticado : Estado()
    object NaoAutenticado : Estado()
}

// Exemplo de uso da classe selada
fun main() {
    val estados: List<Estado> = listOf(
        Estado.Inicial,
        Estado.Carregando,
        Estado.Sucesso("Dados carregados com sucesso"),
        Estado.Erro("Ocorreu um erro na operação"),
        Estado.Autenticado,
        Estado.NaoAutenticado
    )
    
    estados.forEach { estado ->
        when (estado) {
            is Estado.Inicial -> println("Estado inicial")
            is Estado.Carregando -> println("Carregando...")
            is Estado.Sucesso -> println("Sucesso: ${estado.dados}")
            is Estado.Erro -> println("Erro: ${estado.mensagem}")
            is Estado.Autenticado -> println("Usuário autenticado")
            is Estado.NaoAutenticado -> println("Usuário não autenticado")
        }
    }
}