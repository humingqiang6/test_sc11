// Groovy closure for filtering strings by length
// Random file generated

def filterByLength = { strings, minLength ->
    return strings.findAll { it.length() >= minLength }
}

// Usage example:
// def words = ["cat", "elephant", "dog", "hippopotamus"]
// def longWords = filterByLength(words, 5)
// println longWords  // Output: [elephant, hippopotamus]

return filterByLength
