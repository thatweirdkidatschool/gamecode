extends State
class_name firejab_recovery

func Enter():
	get_parent().get_parent().get_child(2).remove_from_group("lv1")
	get_parent().get_parent().get_child(1).play("firejab_recovery")

func Exit():
	get_parent().get_parent().get_child(2).remove_from_group("lv1")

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
	
	if canclable == true:
		if Input.is_action_just_pressed("cast"):
			if get_parent().get_parent().spellmade == "":
				Transitioned.emit(self, "firejab_action")
			elif get_parent().get_parent().spellmade == "1":
				Transitioned.emit(self, "summonfirebolt")
			elif get_parent().get_parent().spellmade == "2":
				Transitioned.emit(self, "firedash_action")
			elif get_parent().get_parent().spellmade == "3":
				Transitioned.emit(self, "fireloop")
			elif get_parent().get_parent().spellmade == "23":
				Transitioned.emit(self, "dp")
			elif get_parent().get_parent().spellmade == "234" and get_parent().get_parent().meter == 50:
				Transitioned.emit(self, "busterwulf")
			else:
				get_parent().get_parent().spellmade = ""

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	if _anim_name.count("firejab_recovery"):
		Transitioned.emit(self,"playeridle")
		canclable = false
