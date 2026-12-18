extends State
class_name fireloop

func Enter():
	canclable = false
	get_parent().get_parent().get_child(2).add_to_group("lv2")
	get_parent().get_parent().spellmade = ""
	get_parent().get_parent().get_child(1).play("fireloop")

func Exit():
	pass

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	if Input.is_action_just_pressed("casting1"):
		get_parent().get_parent().spellmade += "1"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting2"):
		get_parent().get_parent().spellmade += "2"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting3"):
		get_parent().get_parent().spellmade += "3"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting4"):
		get_parent().get_parent().spellmade += "4"
		#print(spellmade)

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		canclable = true

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name.count("fireloop"):
		Transitioned.emit(self,"fireloop_recovery")
