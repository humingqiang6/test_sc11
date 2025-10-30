/**
 * Функция для фильтрации списка строк
 * @param strings Список строк для фильтрации
 * @param minLength Минимальная длина строки для включения в результат
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, minLength: Int = 3): List<String> {
    return strings.filter { it.length > minLength }
}

// Пример использования
fun main() {
    val listOfStrings = listOf("hello", "hi", "kotlin", "code", "fun", "a", "test")
    val filtered = filterStrings(listOfStrings)
    println("Исходный список: $listOfStrings")
    println("Отфильтрованный список (длина > 3): $filtered")
    
    val filteredWithCustomLength = filterStrings(listOfStrings, 4)
    println("Отфильтрованный список (длина > 4): $filteredWithCustomLength")
}