package main

import "core:slice"
import "core:fmt"
import "../common"

// INPUT :: "test_input.txt"  
INPUT :: "puzzle_input.txt"

waypoints := [6]rune{'r','o','y','g','b','v'}

Command :: struct {
    char: rune,
    count: int,
    index: int,
}

main :: proc() {
    cmds: [dynamic]rune
    defer delete(cmds)

    data, ok := common.read_file(INPUT, #directory)
    defer delete(data)
    if !ok do return


    for item in data {
        append(&cmds, item)
    }

    fmt.printfln("Part 1: %d", solve(cmds))
    fmt.printfln("Part 2: %d", solve(rearrange(cmds)))
}

solve :: proc(cmds: [dynamic]rune) -> int {
    accumulator := 0
    last_idx := 0
    curr_idx := 0

    for cmd in cmds {
        if last_idx >= len(waypoints) do last_idx = 0

        for point, i in waypoints {
            if cmd == point {
                curr_idx = i 
                break
            }
        }

        if curr_idx == last_idx {
            accumulator += len(waypoints)
        } else if curr_idx < last_idx {
            accumulator += len(waypoints[last_idx:]) + curr_idx 
            last_idx = curr_idx
        } else {
            accumulator += curr_idx - last_idx
            last_idx = curr_idx
        } 
    } 

    return accumulator 
}

rearrange :: proc(cmds: [dynamic]rune) -> [dynamic]rune{
    counts := make(map[rune]Command, len(waypoints))
    defer delete(counts)
    
    for ch, i in waypoints {
        counts[ch] = Command{
            char = ch,
            count = 0,
            index = i,
        }
    }

    for cmd in cmds {
        if entry, exists := &counts[cmd]; exists {
            entry.count += 1
        }
    }

    entries := make([dynamic]Command, 0, len(counts))
    defer delete(entries)

    for _, entry in counts {
        append(&entries, entry)
    }

    slice.sort_by(entries[:], proc(a, b: Command) -> bool {
        return a.index > b.index
    })

    new_cmds: [dynamic]rune
    for entry in entries[len(waypoints) - 1:] {
        for _ in 0..<entry.count do append(&new_cmds, entry.char)
    }
    for entry in entries[:len(waypoints) - 1] {
        for _ in 0..<entry.count do append(&new_cmds, entry.char)
    }

    return new_cmds
}
