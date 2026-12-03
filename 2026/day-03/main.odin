package main

import "core:fmt"
import "../common"

//INPUT :: "test_input.txt"  
INPUT :: "puzzle_input.txt"

main :: proc() {
    grid: [dynamic][dynamic]rune
    defer delete(grid)

    data, ok := common.read_file_lines(INPUT, #directory)
    if !ok do return
    defer delete(data)

    for line, i in data {
        row: [dynamic]rune
        for ch in line {
            append(&row, ch)
        }
        append(&grid, row)
    }

    fmt.printfln("Part 1: %d", solve(grid))
}

solve :: proc(grid: [dynamic][dynamic]rune) -> int {
    sq_count := 0

    for line, y in grid {
        for curr_x in 0..<len(line) { 
            if line[curr_x] != '#' do continue

            for next_x in curr_x + 1..<len(line) {
                if line[next_x] != '#' do continue

                dist := next_x - curr_x
                target_y := y + dist

                if target_y < len(grid) {
                    if grid[target_y][curr_x] == '#' && grid[target_y][next_x] == '#' {
                        sq_count += 1 
                    }
                }
            }
        }
    }

    return sq_count
}
