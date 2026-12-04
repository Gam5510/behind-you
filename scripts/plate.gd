extends Area2D

var pressed := false

func _physics_process(_delta):
	pressed=false
	for b in get_overlapping_bodies():
		if b.is_in_group("player"):
			pressed= true
	for a in get_overlapping_areas():
		if a.is_in_group("shadow") and a.visible:
			pressed =true
	if pressed: 
		$Sprite2D.frame= 1 
	else:
		$Sprite2D.frame=0 
