package main

import "core:fmt"
import "core:os"
import "core:strings"


main :: proc() {
	
	fpath := "day02/input.txt"

	data, err := os.read_entire_file_from_path(fpath, context.allocator)
	if err != nil {
		fmt.eprintln("error reading file")
	}
	defer delete(data)

	it := strings.trim_right_space(string(data))


	fmt.println(part_1(it))
	fmt.println(part_2(it))
}

part_1 :: proc(st: string) -> int {
	SEQ := "roygbv"
	
	out := 0
	ptr := 0 
	for s in st {
		idx := strings.index_rune(SEQ, s)
		out += ((len(SEQ) + idx - ptr - 1) % len(SEQ)) + 1
		ptr = (out)  % len(SEQ)  
	}

	return out
}


part_2 :: proc(st: string) -> int {
	FARTHEST_SEQ := "rvbgyo"
	fm := make(map[u8]int)

	defer delete(fm)

	for _,i in st {
		fm[st[i]] += 1
	}

	inp := make([dynamic]u8, len(st))
	defer delete(inp)
	for _,i in FARTHEST_SEQ {
		for x in 0..<fm[FARTHEST_SEQ[i]] {
			append(&inp, FARTHEST_SEQ[i])
		}
	}

	return part_1(string(inp[:]))
}

