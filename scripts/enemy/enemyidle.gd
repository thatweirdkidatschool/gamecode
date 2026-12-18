extends State
class_name enemyidle

func Enter():
	pass

func Exit():
	pass

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerhitbox"):
		playerhitboxlvl = area
		Transitioned.emit(self,"enemyhitstun")
