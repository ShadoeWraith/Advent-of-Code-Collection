package main

import "core:slice"
import "core:strconv"
import "core:fmt"
import "../common"

ID :: struct {
    value: int,
    count: int,
}

INPUT :: "./test_input.txt"

main :: proc() {
    ids: [dynamic]int
    defer delete(ids)

    data, ok := common.read_file_lines(INPUT, #directory) 
    if !ok do return 

    for item in data {
        num, parse_ok := strconv.parse_int(item)
        if !parse_ok do return
        append(&ids, num)
    }

    fmt.printfln("Part 1: %v", solve(ids, true))
}

solve :: proc(ids: [dynamic]int, most_common: bool) -> int {
    counts := make(map[int]int)
    defer delete(counts)
    product := 1

    for i in ids {
        counts[i] += 1
    } 

    entries := make([dynamic]int, 0, len(counts))
    defer delete(entries)

    for k in counts {
        append(&entries, k)
    }

    slice.sort_by(entries[:], proc(a, b: int) -> bool {
        return a > b
    })
    if !most_common do slice.reverse(entries[:])

    first_three := entries[:3] 
    for entry in first_three {
        product *= entry
    }

    return product
}
