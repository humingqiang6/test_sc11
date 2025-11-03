package main

import (
	"fmt"
)

func main() {
	// Create an empty slice
	mySlice := []int{}
	
	// Add elements to the slice using append
	mySlice = append(mySlice, 1)
	mySlice = append(mySlice, 2)
	mySlice = append(mySlice, 3)
	
	// Add multiple elements at once
	mySlice = append(mySlice, 4, 5, 6)
	
	// Print the slice after each addition to see the changes
	fmt.Println("Slice after adding elements:", mySlice)
	
	// We can also append one slice to another
	anotherSlice := []int{7, 8, 9}
	mySlice = append(mySlice, anotherSlice...)
	fmt.Println("Slice after appending another slice:", mySlice)
}