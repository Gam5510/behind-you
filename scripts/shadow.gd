extends Area2D
class_name Shadow

var path:Array=[]
var walking:=false


func step(current_frame: int) -> void:
	var path_i:=current_frame-Global.SHADOW_DELAY
	var has_s:=path_i >=0
	visible = has_s
	if not has_s:
		return
	var last_i:= path.size()-1
	position= path[min(path_i, last_i)]
	walking=path_i<last_i
	


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and walking:
		body.hit_by_shadow(self)
	
