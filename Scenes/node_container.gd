extends GridContainer

var node = load("res://Scenes/node.tscn")
var column = 10
var row = 16

func _ready() -> void:
	for child in get_children():
		child.free()
	for i in range(column * row):
		var new_node = node.instantiate()
		new_node.idx = i
		add_child(new_node)
