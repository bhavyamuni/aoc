package main

import "core:container/queue"
import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"


main :: proc() {
	fpath := "day06/input.txt"

	data, err := os.read_entire_file_from_path(fpath, context.allocator)
	if err != nil {
		fmt.eprintln("error reading file")
	}

	lines := strings.split_lines(strings.trim_right(string(data), "\n"))
	defer delete(data)

	adj_list := make(map[int][dynamic]int)
	defer {
		for k in adj_list do delete(adj_list[k])
		delete(adj_list)
	}

	for line in lines {
		n, ok := strconv.parse_int(strings.split(line, "-")[0])
		nums_str := strings.split(line, "-")[1]
		nums := strings.split(nums_str, ",")
		defer delete(nums)
		nums_good := make([dynamic]int, 0, 4)
		for ns, i in nums {
			n_good, ok := strconv.parse_int(ns)
			append(&nums_good, n_good)
		}
		adj_list[n] = nums_good
	}
	complete_adj(&adj_list)
	// fmt.println(part_1(&adj_list))
	fmt.println(part_2(&adj_list))
}

complete_adj :: proc(adj: ^map[int][dynamic]int) {
	for k, verts in adj {
		for v in verts {
			if !(v in adj^) {
				adj^[v] = make([dynamic]int, 0, 4)
			}
			index, found := slice.linear_search(adj^[v][:], k)
			if !found {
				append(&adj^[v], k)
			}
		}
	}
}

delete_vert :: proc(vert: int, adj: ^map[int][dynamic]int) {
	removing_verts := adj^[vert]

	for v in removing_verts {
		if idx, found := slice.linear_search(adj^[v][:], vert); found {
			ordered_remove(&adj^[v], idx)
		}
	}
	delete_key(adj, vert)
}

part_1 :: proc(adj: ^map[int][dynamic]int) -> int {
	for len(adj) > 1 {
		outer_layer := make([dynamic]int, 0, 4)
		defer delete(outer_layer)
		for vert in adj {
			if len(adj^[vert]) < 4 {
				append(&outer_layer, vert)
			}
		}
		if len(outer_layer) < 1 do break
		for i in outer_layer {
			delete_vert(i, adj)
		}
	}

	for k in adj {
		return k
	}

	return 0
}

Light :: struct {
	x, y: int,
	val:  int,
}

find_dist :: proc(vert: int, target: int, adj: ^map[int][dynamic]int) -> int {
	q := make([dynamic]int, 0, 4)
	defer delete(q)
	visited := make(map[int]int)
	defer delete(visited)

	append(&q, vert)
	d := 0
	for len(q) > 0 {
		top := pop_front(&q)
		if top == target do return visited[top]
		neighbors := adj^[top]
		for n in neighbors {
			if n in visited do continue
			visited[n] = visited[top] + 1
			append(&q, n)
		}
	}
	return visited[target]
}

meets_all_dists :: proc(
	light: Light,
	val: int,
	known_lights: map[int]Light,
	adj: ^map[int][dynamic]int,
) -> bool {

	for v, l in known_lights {
		dist_from_l := abs(light.x - l.x) + abs(light.y - l.y)
		if dist_from_l != find_dist(v, val, adj) do return false
	}
	return true
}

part_2 :: proc(adj: ^map[int][dynamic]int) -> int {
	light1 := Light{47, 30, 1}
	light2 := Light{29, 59, 2}
	light3 := Light{56, 35, 3}
	known_lights := make(map[int]Light)
	known_lights[1] = light1
	known_lights[2] = light2
	known_lights[3] = light3
	defer delete(known_lights)
	for v in 0 ..= 50 {
		out := make(map[Light]struct{})
		defer delete(out)
		d1 := find_dist(1, v, adj)
		for x in (light1.x - d1) ..< (light1.x + d1) {
			dy := d1 - abs(x - light1.x)

			possible1 := Light{x, light1.y + dy, v}
			possible2 := Light{x, light1.y - dy, v}

			if meets_all_dists(possible1, v, known_lights, adj) do out[possible1] = {}
			if meets_all_dists(possible2, v, known_lights, adj) do out[possible2] = {}
		}

		if len(out) == 1 {
			for k in out do known_lights[v] = k

		}
	}
	d1 := find_dist(1, 2026, adj)
	out := make(map[Light]struct{})
	for x in (light1.x - d1) ..< (light1.x + d1) {
		dy := d1 - abs(x - light1.x)

		possible1 := Light{x, light1.y + dy, 2026}
		possible2 := Light{x, light1.y - dy, 2026}

		if meets_all_dists(possible1, 2026, known_lights, adj) do out[possible1] = {}
		if meets_all_dists(possible2, 2026, known_lights, adj) do out[possible2] = {}
	}

	fmt.println(out)
	return 0
}
