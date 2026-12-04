extends Node

const SHADOW_SCENE=preload("res://scenes/shadow.tscn")
@onready var fade = $UI/Fade
@onready var night_l = $UI/Fade/NightLabel
var frame:=0
var door_o :=false

func _ready() -> void:
	show_night()
	for night_n in Global.paths:
		var shadow=SHADOW_SCENE.instantiate()
		shadow.path=Global.paths[night_n]
		$Shadows.add_child(shadow)

func _physics_process(_delta: float) -> void:
	frame +=1
	for shadow in $Shadows.get_children():
		shadow.step(frame)
	if not door_o and $Plate1.pressed and $Plate2.pressed:
		door_o= true
		$Door/Sprite2D.frame= 1


func _on_door_zone_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	if door_o:
		get_tree().change_scene_to_file.call_deferred("res://scenes/ending.tscn")
	else:
		show_hint("Locked. Both plates must be pressed.")
		
func _on_door_zone_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		$UI/Hint.hide()

func show_hint(text):
	$UI/Hint/Label.text=text
	$UI/Hint.modulate.a= 0
	$UI/Hint.show()
	create_tween().tween_property($UI/Hint,"modulate:a",1.0, 0.25)

func show_night():
	fade.show()
	fade.modulate.a=1.0
	night_l.text= "NIGHT %d"%Global.night
	var tw= create_tween()
	tw.tween_interval(1.2)
	tw.tween_property(fade,"modulate:a", 0.0,0.8)
