package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"

main :: proc() {
	
	fpath := "day01/input.txt"

	data, err := os.read_entire_file_from_path(fpath, context.allocator)
	if err != nil {
		fmt.eprintln("error reading file")
	}
	defer delete(data)

	it := string(data)

	ctr := make(map[int]int)
	defer delete(ctr)
	for line in strings.split_lines_iterator(&it) {
		n, ok := strconv.parse_int(line)

		if ok {	
			ctr[n] += 1
		}
		else {
			fmt.eprintln("eror reading num")
		}
	}

	fmt.println(ctr)

	
	fmt.println(part_1(&ctr))
	fmt.println(part_2(&ctr))
}

part_1 :: proc(ctr: ^map[int]int) -> int {
	out := 1
	for i := 0; i < 3; i += 1 {
		top_k, top_v := pop_top(ctr)
		out *= top_k
	}
	
	return out

}


part_2 :: proc(ctr: ^map[int]int) -> int {
	out := 1
	for i := 0; i < 3; i += 1 {
		bot_k, bot_v := pop_bot(ctr)
		out *= bot_k
	}
	
	return out
}

pop_bot :: proc(mp: ^map[int]int) -> (int, int) {
	min_k := max(int)
	min_v := max(int)
	for k,v in mp {
		if v < min_v {
			min_k = k
			min_v = v
		}
	}
	del_k, del_v := delete_key(mp, min_k)

	return del_k, del_v 
}

pop_top :: proc(mp: ^map[int]int) -> (int, int) {
	max_k := 0
	max_v := 0
	for k,v in mp {
		if v > max_v {
			max_k = k
			max_v = v
		}
	}
	del_k, del_v := delete_key(mp, max_k)

	return del_k, del_v 
}
