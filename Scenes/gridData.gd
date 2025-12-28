extends Node

var grid_data = []

func _extract_grid(grid_container: GridContainer, rows: int, cols: int):
	var grid = []
	
	for i in range(rows*cols):
		grid.append(0)
	
	var i = 0
	# đọc dữ liệu từ child
	for child in grid_container.get_children():
		grid[i] = child.get_value()
		i += 1
	grid_data = grid
	print(grid_data)

func _export_grid_data():
	return grid_data
