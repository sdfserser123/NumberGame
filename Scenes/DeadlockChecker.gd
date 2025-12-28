extends Node

# =========================
# PUBLIC API
# =========================

func has_valid_move(grid_container: GridContainer, rows: int, cols: int) -> bool:
	var grid = _extract_grid(grid_container, rows, cols)
	var prefix = _build_prefix_sum(grid, rows, cols)
	
	for r1 in range(rows):
		for r2 in range(r1, rows):

			# cắt sớm: chiều cao không cần > 10
			if r2 - r1 + 1 > 10:
				break

			for c1 in range(cols):
				for c2 in range(c1, cols):

					# cắt sớm: diện tích > 10 thì bỏ
					var area = (r2 - r1 + 1) * (c2 - c1 + 1)
					if area > 10:
						break

					var sum = _rect_sum(prefix, r1, c1, r2, c2)
					if sum == 10:
						print("Continue")
						print("Left options: [", r1, ", ", c1,"]","[" ,r2,", ", c2,"]")
						return true   # còn nước đi
	print("Lose")
	return false  # deadlock

func _extract_grid(grid_container: GridContainer, rows: int, cols: int) -> Array:
	var grid = []

	# init mảng 2D
	for r in range(rows):
		grid.append([])
		for c in range(cols):
			grid[r].append(0)

	# đọc dữ liệu từ child
	for child in grid_container.get_children():
		var idx = child.get_index()
		var r = idx / cols
		var c = idx % cols
		grid[r][c] = child.get_value()

	return grid

func _rect_sum(P: Array, r1: int, c1: int, r2: int, c2: int) -> int:
	var total = P[r2][c2]

	if r1 > 0:
		total -= P[r1-1][c2]
	if c1 > 0:
		total -= P[r2][c1-1]
	if r1 > 0 and c1 > 0:
		total += P[r1-1][c1-1]

	return total

func _build_prefix_sum(grid: Array, rows: int, cols: int) -> Array:
	var P = []

	for r in range(rows):
		P.append([])
		for c in range(cols):
			var up    = P[r-1][c]     if r > 0 else 0
			var left  = P[r][c-1]     if c > 0 else 0
			var diag  = P[r-1][c-1]   if r > 0 and c > 0 else 0

			P[r].append(grid[r][c] + up + left - diag)

	return P
