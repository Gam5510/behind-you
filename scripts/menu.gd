extends Control

func _input(event):
	if event is InputEventKey and event.pressed:
		Global.night = 1
		Global.paths = {}
		get_tree().change_scene_to_file("res://scenes/game.tscn")
