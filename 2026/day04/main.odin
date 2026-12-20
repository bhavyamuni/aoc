package main

import "core:fmt"
import "core:os"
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

part_1 :: proc(st: []string) -> int {
	ctr := 0
	for line in st {
		for step in 1 ..= len(line) {
			okay := true
			for start in 0 ..< len(line) {
				seen: u8 = '?'
				for idx := start; idx < len(line); idx += step {
					if line[idx] != '?' && seen == '?' do seen = line[idx]
					else if (line[idx] != '?') && line[idx] != seen {
						okay = false
					}
				}
			}
			if okay {
				ctr += step
				break

			}
		}
	}

	return ctr
}

part_2 :: proc(lines: []string) -> int {
	ctr := 0
	st := [1]string{strings.join(lines, "")}

	for line in st {
		for step in 1 ..= len(line) {
			okay := true
			for start in 0 ..< len(line) {
				seen: u8 = '?'
				for idx := start; idx < len(line); idx += step {
					if line[idx] != '?' && seen == '?' do seen = line[idx]
					else if (line[idx] != '?') && line[idx] != seen {
						okay = false
					}
				}
			}
			if okay {
				ctr += step
				break

			}
		}
	}

	return ctr


}
