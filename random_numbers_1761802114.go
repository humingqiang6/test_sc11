package main

import (
	"fmt"
	"time"
)

func printNumbers(ch chan int, start, end int) {
	for i := start; i <= end; i++ {
		ch <- i
	}
	close(ch)
}

func main() {
	ch := make(chan int)
	
	// Start the goroutine to generate numbers
	go printNumbers(ch, 1, 10)
	
	// Print numbers received from the channel
	for num := range ch {
		fmt.Println(num)
		time.Sleep(100 * time.Millisecond) // Small delay to see the output clearly
	}
}