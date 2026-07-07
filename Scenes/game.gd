extends Node2D
@onready var select_area: Area2D = $selectArea
@onready var select_collision: CollisionShape2D = $selectArea/selectCollision
@onready var shape = select_collision.shape as RectangleShape2D
@onready var select_area_ui: ColorRect = $SelectAreaUI
@onready var sec_timer: Timer = $Timer/SecTimer
@onready var timer_lb: Label = $Timer/TimerLb
@onready var timer: Timer = $Timer
@onready var node_container: GridContainer = $nodeContainer
@onready var pause_ui: ColorRect = $UI/PauseUI
@onready var end_ui: ColorRect = $UI/EndUI
@onready var score_mark: Label = $ScoreUI/ScoreMark
@onready var score_num: Label = $UI/EndUI/ScoreNum
@onready var block_input: ColorRect = $UI/BlockInput


var pos1
var pos2
var nodes = []
var time = 120
var score = 0

var is_dragging = false
var is_lost = false
var pausing = false

func _ready() -> void:
	select_collision.disabled = true
	timer_lb.text = str(time) + "s"

func _process(delta: float) -> void:
	if !pausing or !is_lost:
		if Input.is_action_just_pressed("LeftMouse"):
			pos1 = get_global_mouse_position()
			is_dragging = true
		if is_dragging:
			pos2 = get_global_mouse_position()
			select_collision.disabled = false
			select_area.position = Vector2((pos1.x + pos2.x)/2, (pos1.y + pos2.y)/2)
			shape.size = Vector2(abs(pos2.x - pos1.x), abs(pos2.y - pos1.y))
			select_area_ui.position = Vector2(((pos1.x + pos2.x)/2) - (shape.size.x)/2, ((pos1.y + pos2.y)/2) - (shape.size.y)/2)
			select_area_ui.size = shape.size
		if Input.is_action_just_released("LeftMouse"):
			execute()
			select_area.position = Vector2(0,0)
			shape.size = Vector2(0,0)
			select_area_ui.size = Vector2(0,0)
			select_area_ui.position = Vector2(0,0)
			select_collision.disabled = true
			is_dragging = false

func execute():
	var sum = 0
	var count = 0
	for node in nodes:
		sum += node.value
	if sum == 10:
		for node in nodes:
			node.get_executed()
			count += 1
		print("Ngon!")
		score += count * 10 
		score_mark.text = str(score)
		score_num.text = str(score)
		if not DeadlockChecker.has_valid_move(node_container, 16, 10):
			print("GAME OVER – không còn nước đi")
			losing()
		else:
			print("Continue")

func losing():
	is_lost = true
	var tween = end_ui.create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(end_ui,"position",Vector2(504,170),0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tween.play()

func _on_select_area_body_entered(body: Node2D) -> void:
	nodes.append(body)
	print("Chosing: ")
	for node in nodes:
		node.is_selected = true
		print(node.value, " ")

func _on_select_area_body_exited(body: Node2D) -> void:
	if nodes.has(body):
		body.is_selected = false
		nodes.erase(body)

func _on_sec_timer_timeout() -> void:
	if !is_lost:
		time -= 1
		timer_lb.text = str(time) + "s"

func _on_timer_timeout() -> void:
	losing()

func _on_pause_btn_pressed() -> void:
	if !is_lost:
		pausing = true
		var tween = pause_ui.create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(pause_ui,"position",Vector2(443,183),0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
		tween.play()

func _on_continue_btn_pressed() -> void:
	if !is_lost:
		pausing = false
		var tween = pause_ui.create_tween()
		tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(pause_ui,"position",Vector2(443,-383),0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
		tween.play()

func _on_retry_btn_pressed() -> void:
	get_tree().reload_current_scene()


func _on_quit_btn_pressed() -> void:
	get_tree().quit()
