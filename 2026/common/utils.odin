package common

import "core:path/filepath"
import "core:strings"
import "core:fmt"
import "core:os"

read_file :: proc(file_name: string, dir: string, allocator := context.allocator) -> (string, bool) {
    input, join_err := filepath.join([]string{dir, file_name})
    defer delete(input)
    if join_err != nil {
        fmt.eprintf("Error joining path: %v\n", join_err)
        return "", false
    }

    data, read_err := os.read_entire_file(input, allocator)
    if read_err != nil {
        fmt.eprintf("Error: Could not read file %s (%v)\n", input, read_err)
        return "", false
    }

    trimmed := strings.trim_space(string(data))
    return trimmed, true
}

read_file_lines :: proc(file_name: string, dir: string, allocator := context.allocator) -> ([dynamic]string, bool) {
    data, ok := read_file(file_name, dir, allocator)
    if !ok do return nil, false

    lines := make([dynamic]string, allocator)
    for line in strings.split_lines(data) {
        append(&lines, line)
    }

    return lines, true
} 
