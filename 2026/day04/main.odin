package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	fpath := "day04/input.txt"

	data, err := os.read_entire_file_from_path(fpath, context.allocator)
	if err != nil {
		fmt.eprintln("error reading file")
	}

	lines := strings.split_lines(strings.trim_right(string(data), "\n"))
	defer delete(data)

	fmt.println(part_1(lines))
	fmt.println(part_2(lines))
}

Instruction :: struct {
	type:   Type,
	value:  int,
	value2: int,
}

Type :: enum {
	Append,
	Multiply,
	Divide,
	Replace,
	Octal,
	Backspace,
}

create_instruction :: proc(inp: string) -> Instruction {
	switch {
	case strings.has_prefix(inp, "*"):
		val, ok := strconv.parse_int(inp[1:])
		return Instruction{Type.Multiply, val, 0}
	case strings.has_prefix(inp, "/"):
		val, ok := strconv.parse_int(inp[1:])
		return Instruction{Type.Divide, val, 0}
	case strings.contains(inp, "->"):
		val, ok := strconv.parse_int(strings.split(inp, "->")[0])
		val2, ok2 := strconv.parse_int(strings.split(inp, "->")[1])
		return Instruction{Type.Replace, val, val2}
	case inp == "oct":
		return Instruction{Type.Octal, 0, 0}
	case inp == "bksp":
		return Instruction{Type.Backspace, 0, 0}
	}

	val, ok := strconv.parse_int(inp)
	return Instruction{Type.Append, val, 0}
}

part_1 :: proc(st: []string) -> int {
	for line in st {
		instruction_set := make(map[Instruction]struct{})
		defer delete(instruction_set)

		parts := strings.split(line, "] ")
		defer delete(parts)
		for part in parts {
			ins := create_instruction(part[1:])
			instruction_set[ins] = {}
		}
		fmt.println(instruction_set)
	}

	return 0
}

part_2 :: proc(lines: []string) -> int {
	return 0
}
