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
    vals: [dynamic]int

    // input := "test_input.txt"  
    input := "puzzle_input.txt"

    content, err := os.read_entire_file(input, context.temp_allocator)
    if err != nil {
        fmt.eprint(err)
        return
    }

    trimmed := strings.trim_space(string(content))
    if trimmed == "" do return

    for num in strings.split_lines(trimmed) {
        i_num, ok := strconv.parse_int(num) 
        if !ok do return

        append(&vals, i_num)
    }

    fmt.printfln("Part One: %v", part_one(vals))
    fmt.printfln("Part Two: %v", part_two(vals))
}

/*
# Identify the three most common IDs
# Multiply the three most common IDs together

# Test answer: 186276
# Puzzle answer: 228101132
*/
part_one :: proc(vals: [dynamic]int) -> int {
    ids: [dynamic]ID 
    product := 1

    for val in vals {
        found := false
        for &id in ids {
            if id.value == val {
                id.count += 1
                found = true
                break
            }         
        }
        if !found {
            append(&ids, {
                value = val,
                count = 1
            })
        }
    } 

    slice.sort_by(ids[:], proc(a, b: ID) -> bool {
        return a.count > b.count
    })

    most_common := ids[:min(3, len(ids))]
    for id in most_common {
        product *= id.value
    }

    return product
}

/*
# Identify the three least common IDs
# Multiply the three least common IDs together

# Test answer: 193050
# Puzzle answer: 82294380
*/
part_two :: proc(vals: [dynamic]int) -> int {
    ids: [dynamic]ID 
    product := 1

    for val in vals {
        found := false
        for &id in ids {
            if id.value == val {
                id.count += 1
                found = true
                break
            }         
        }
        if !found {
            append(&ids, {
                value = val,
                count = 1
            })
        }
    } 

    // Only difference is reversed sort order
    slice.sort_by(ids[:], proc(a, b: ID) -> bool {
        return a.count < b.count
    })

    least_common := ids[:min(3, len(ids))]
    for id in least_common {
        product *= id.value
    }

    return product
}
