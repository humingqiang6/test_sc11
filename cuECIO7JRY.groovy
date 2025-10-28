// Groovy closure for filtering a list
// Random file generated

def filterEvenNumbers = { numbers ->
    return numbers.findAll { it % 2 == 0 }
}

// Usage example:
// def myList = [1, 2, 3, 4, 5, 6]
// def filtered = filterEvenNumbers(myList)
// println filtered  // Output: [2, 4, 6]

return filterEvenNumbers
