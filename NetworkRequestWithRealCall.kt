import kotlinx.coroutines.*
import java.io.File
import java.net.URI
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.time.Duration
import java.util.*

// 使用Java 11+ 的HttpClient发起实际网络请求
class NetworkClient {
    private val client = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(5))
        .build()

    suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        val request = HttpRequest.newBuilder()
            .uri(URI(url))
            .timeout(Duration.ofSeconds(10))
            .header("User-Agent", "Kotlin-Coroutine-Client/1.0")
            .GET()
            .build()

        try {
            val response = client.send(request, HttpResponse.BodyHandlers.ofString())
            response.body()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(12) {
        sb.append(('a'..'z').random())
    }
    return "random_${sb}_output.kt"
}

fun main() = runBlocking {
    println("使用Kotlin协程发起网络请求...")
    
    val networkClient = NetworkClient()
    
    // 使用协程发起网络请求
    val response = withTimeoutOrNull(15000) { // 15秒超时
        networkClient.makeNetworkRequest("https://httpbin.org/get?source=kotlin_coroutine")
    }
    
    if (response != null) {
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        
        // 将响应内容保存到随机命名的.kt文件中
        val file = File(randomFileName)
        file.writeText("""
            /*
             * 网络请求响应结果
             * 生成时间: ${Date()}
             * 源文件: NetworkRequestWithRealCall.kt
             */
            
            object NetworkResponse {
                const val RESPONSE = \"\"\"$response\"\"\"
                
                fun getResponse(): String {
                    return RESPONSE
                }
                
                // 打印响应内容
                fun printResponse() {
                    println("=== 网络请求响应 ===")
                    println(RESPONSE)
                    println("==================")
                }
            }
            
            // 示例使用
            fun main() {
                println("从随机命名的.kt文件中获取网络请求响应:")
                NetworkResponse.printResponse()
            }
        """.trimIndent())
        
        println("✅ 网络请求成功完成！")
        println("📄 响应已保存到文件: $randomFileName")
        println("\n📋 响应内容预览:")
        println(response.take(200) + if (response.length > 200) "..." else "")
        println("\n📋 完整响应长度: ${response.length} 字符")
    } else {
        println("❌ 网络请求超时或失败")
        
        // 即使请求失败，也创建一个包含错误信息的文件
        val randomFileName = generateRandomFileName()
        val errorResponse = """
            {
                "error": "Network request timed out or failed",
                "timestamp": "${Date()}",
                "status": "failed"
            }
        """.trimIndent()
        
        val file = File(randomFileName)
        file.writeText("""
            /*
             * 网络请求响应结果 (失败情况)
             * 生成时间: ${Date()}
             * 源文件: NetworkRequestWithRealCall.kt
             */
            
            object NetworkResponse {
                const val RESPONSE = \"\"\"$errorResponse\"\"\"
                
                fun getResponse(): String {
                    return RESPONSE
                }
                
                // 打印响应内容
                fun printResponse() {
                    println("=== 网络请求响应 (失败) ===")
                    println(RESPONSE)
                    println("==================")
                }
            }
            
            // 示例使用
            fun main() {
                println("从随机命名的.kt文件中获取网络请求响应:")
                NetworkResponse.printResponse()
            }
        """.trimIndent())
        
        println("📄 错误信息已保存到文件: $randomFileName")
    }
}