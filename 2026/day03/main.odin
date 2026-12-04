package main

import "core:fmt"
import "core:os"
import "core:strings"


main :: proc() {
	
	fpath := "day03/input.txt"

	data, err := os.read_entire_file_from_path(fpath, context.allocator)
	if err != nil {
		fmt.eprintln("error reading file")
	}

	lines := strings.split_lines(strings.trim_right(string(data), "\n"))
	defer delete(data)

	fmt.println(part_1(lines))
	fmt.println(part_2(lines))
}

Tree :: struct {
	x,y: int
}


part_1 :: proc(st: []string) -> int {
	trees := make(map[Tree]struct{})
	defer delete(trees)

	populate_trees(st, &trees)
	ctr := 0

	for tree in trees {
		for tree2 in trees{
			if tree == tree2 do continue
			
			x_dist := tree2.x - tree.x
			y_dist := tree2.y - tree.y
		
			if x_dist == y_dist && (Tree{tree.x, tree2.y} in trees) && (Tree{tree2.x, tree.y} in trees) do ctr += 1
		}
	}
	return ctr / 2
}

part_2 :: proc(st: []string) -> int {
	trees := make(map[Tree]struct{})
	defer delete(trees)

	populate_trees(st, &trees)
	ctr := 0
	
	for tree in trees {
		for tree2 in trees{
			if tree == tree2 do continue
			
			x_dist := tree2.x - tree.x
			y_dist := tree2.y - tree.y
			
			poss_tree1 := Tree{tree.x-y_dist, tree.y+x_dist}
			poss_tree2 := Tree{tree2.x-y_dist, tree2.y+x_dist}
			
			if (poss_tree1 in trees && poss_tree2 in trees){
				ctr += 1
			} 
		}
	}
	return ctr / 4 
}

populate_trees :: proc(lines: []string, trees: ^map[Tree]struct{}) {
	for row in 0..<len(lines) {
		for col in 0..<len(lines[0]) {
			if lines[row][col] == '#' {
				t := Tree{row, col}
				trees[t] = {}
			}
		}
	}
}
