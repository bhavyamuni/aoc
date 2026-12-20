package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

main :: proc() {
	fpath := "day05/input.txt"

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
	Invalid,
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
	if ok do return Instruction{Type.Append, val, 0}
	return Instruction{Type.Invalid, 0, 0}
}

parse_instruction :: proc(ins: Instruction, value: int) -> int {
	switch ins.type {
	case .Multiply:
		return value * ins.value
	case .Divide:
		return value / ins.value
	case .Append:
		new_val, ok := strconv.parse_int(fmt.tprintf("%d%d", value, ins.value))
		return new_val
	case .Octal:
		new_str := fmt.tprintf("%o", value)
		new_val, ok := strconv.parse_int(new_str)
		return new_val
	case .Backspace:
		return value / 10
	case .Replace:
		all, allocated := strings.replace_all(
			fmt.tprint(value),
			fmt.tprint(ins.value),
			fmt.tprint(ins.value2),
		)
		defer {
			if allocated do delete(all)
		}
		val, ok := strconv.parse_int(all)
		return val
	case .Invalid:
		return value
	}
	return value
}

backtrack :: proc(set: ^map[Instruction]struct{}) -> int {

	seen := make(map[int]struct{})
	defer delete(seen)

	recur :: proc(curr: int, depth: int, seen: ^map[int]struct{}, set: ^map[Instruction]struct{}) {
		seen^[curr] = {}
		// if depth < 3 {
		for ins in set^ {
			new_val := parse_instruction(ins, curr)

			if (len(fmt.tprint(new_val)) <= 4) && !(new_val in seen) do recur(new_val, depth + 1, seen, set)
			// }
		}}
	recur(0, 0, &seen, set)
	tot := 0
	// fmt.println(seen)
	for k in seen do tot += k
	return tot
}

part_1 :: proc(st: []string) -> int {
	for line in st {
		instruction_set := make(map[Instruction]struct{})
		defer delete(instruction_set)

		parts := strings.split(line, "] ")
		defer delete(parts)
		// fmt.println(parts)
		for part in parts {
			if part == "" do continue
			ins := create_instruction(part[1:])
			if ins.type != Type.Invalid do instruction_set[ins] = {}
		}
		// fmt.println(instruction_set)
		fmt.println(backtrack(&instruction_set))

	}

	return 0
}

part_2 :: proc(lines: []string) -> int {
	return 0
}
