package main

import "core:slice"
import "core:strconv"
import "core:strings"
import "core:fmt"
import "core:os"

ID :: struct {
    value: int, 
    count: int,
}

main :: proc() {
    ids: [dynamic]int
    defer delete(ids)

    // input := "test_input.txt"  
    input := "puzzle_input.txt"

    data, err := os.read_entire_file(input, context.temp_allocator)
    if err != nil {
        fmt.eprintfln("Error: could not read file, %v", err)
        return
    }
    defer free_all(context.temp_allocator)

    trimmed := strings.trim_space(string(data))
    if trimmed == "" do return

    for num in strings.split_lines(trimmed) {
        i_num, ok := strconv.parse_int(num) 
        if !ok do return

        append(&ids, i_num)
    }

    fmt.printfln("Part One: %v", solve(ids, true))
    fmt.printfln("Part Two: %v", solve(ids, false))
}

// Updated solution with reference to other people's solutions
solve :: proc(ids: [dynamic]int, most_common: bool) -> int {
    counts := make(map[int]int) 
    defer delete(counts)
    product := 1

    for i in ids {
        counts[i] += 1
    } 

    entries := make([dynamic]ID, 0, len(counts))
    defer delete(entries)

    for k, v in counts {
        append(&entries, ID{value = k, count = v})
    }

    slice.sort_by(entries[:], proc(a, b: ID) -> bool {
        return a.count > b.count
    })
    if !most_common do slice.reverse(entries[:])

    first_three := entries[:min(3, len(entries))]
    for entry in first_three {
        product *= entry.value
    }

    return product
}

// Original solution updated to handle both part1 and part2
solve_1 :: proc(ids: [dynamic]int, most_common: bool) -> int {
    entries: [dynamic]ID 
    defer delete(entries)
    product := 1

    for id in ids {
        found := false
        for &entry in entries {
            if entry.value == id {
                entry.count += 1
                found = true
                break
            }         
        }
        if !found {
            append(&entries, ID{
                value = id,
                count = 1
            })
        }
    } 

    slice.sort_by(entries[:], proc(a, b: ID) -> bool {
        return a.count > b.count
    })
    if !most_common do slice.reverse(entries[:])

    first_three := entries[:min(3, len(entries))]
    for entry in first_three {
        product *= entry.value
    }

    return product
}
