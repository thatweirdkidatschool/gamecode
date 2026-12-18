extends State
class_name firejab_action

func Enter():
	get_parent().get_parent().spellmade = ""
	canclable = false
	get_parent().get_parent().get_child(2).add_to_group("lv1")
	get_parent().get_parent().get_child(1).play("playerfirejab")

func Exit():
	pass

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	if Input.is_action_just_pressed("casting1"):
		get_parent().get_parent().spellmade  += "1"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting2"):
		get_parent().get_parent().spellmade  += "2"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting3"):
		get_parent().get_parent().spellmade  += "3"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting4"):
		get_parent().get_parent().spellmade  += "4"
		#print(spellmade)

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	if _anim_name.count("playerfirejab"):
		Transitioned.emit(self,"firejab_recovery")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		canclable = true
