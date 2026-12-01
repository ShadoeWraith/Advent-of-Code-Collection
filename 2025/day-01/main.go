package main

import (
	"2025/day-01/solutions"
	"2025/utils"
	"fmt"
)

func main() {
	records := utils.ReadFromFile()

	part1Res, _ := solutions.PartOne(records)
	part2Res, _ := solutions.PartTwo(records)

	fmt.Printf("Password for Part 1: %d\n", part1Res)
	fmt.Printf("Password for Part 2: %d\n", part2Res)
}
