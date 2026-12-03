package main

import "core:fmt"
import "../common"

//INPUT :: "test_input.txt"  
INPUT :: "puzzle_input.txt"

Part :: enum {One, Two}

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

    fmt.printfln("Part 1: %d", solve(grid, .One))
    fmt.printfln("Part 2: %d", solve(grid, .Two))
}

solve :: proc(grid: [dynamic][dynamic]rune, part: Part) -> int {
    trees: [dynamic][2]int
    defer delete(trees)

    for row, y in grid {
        for ch, x in row {
            if ch == '#' {
                append(&trees, [2]int{x, y})
            }
        }
    }

    height := len(grid)
    count := 0

    tree_count := len(trees)
    for i in 0..<tree_count {
        tree_a := trees[i]

        for j in 0..<tree_count {
            if i == j do continue 

            tree_b := trees[j]
            edge := tree_b - tree_a

            if part == .One {
                if edge.y != 0 || edge.x <= 0 do continue
            } else {
                if !(edge.x > 0 && edge.y >= 0) do continue
            }

            perp := [2]int{-edge.y, edge.x}
            corner_c := tree_a + perp
            corner_d := tree_b + perp

            if has_tree(grid, height, corner_c) && has_tree(grid, height, corner_d) {
                count += 1
            }
        }
    }

    return count
}

has_tree :: proc(g: [dynamic][dynamic]rune, h: int, pos: [2]int) -> bool {
    if pos.y < 0 || pos.y >= h do return false
    if pos.x < 0 || pos.x >= len(g[pos.y]) do return false
    return g[pos.y][pos.x] == '#'
}
