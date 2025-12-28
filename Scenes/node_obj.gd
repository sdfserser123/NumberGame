extends StaticBody2D

@onready var label: Label = $Label
@onready var node_color: ColorRect = $NodeColor
@onready var interact_area: CollisionShape2D = $InteractArea
@onready var high_light: ColorRect = $highLight

var index = 0
var value
var is_selected = false
@onready var selectable = true

func _process(delta: float) -> void:
	if is_selected && selectable:
		high_light.visible = true
	else:
		high_light.visible = false

func _ready() -> void:
	high_light.visible = false
	value = int(randf_range(1,10))
	label.text = str(value)

func get_executed():
	value = 0
	node_color.color.a = 0
	#interact_area.disabled = true
	selectable = false
	get_parent().update()
	label.text = ""

func get_value():
	return value

func set_idx(idx):
	index = idx
