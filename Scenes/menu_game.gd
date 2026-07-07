extends Node2D

var gameScene = "res://Scenes/game.tscn"

func _on_start_button_pressed() -> void:
	var _gameScene = get_tree().change_scene_to_file(gameScene)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
