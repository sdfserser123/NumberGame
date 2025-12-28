extends Control

@onready var node_obj: StaticBody2D = $NodeObj
var idx = 0
var value = 0

func update():
	value = node_obj.value
	print("updated")

func get_value():
	return node_obj.value

func set_index():
	node_obj.index = idx

func set_value(num):
	node_obj.value = num
	value = node_obj.value
