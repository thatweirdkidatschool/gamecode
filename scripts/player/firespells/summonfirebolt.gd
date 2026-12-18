extends State
class_name summonfirebolt
var spell
var summon

func Enter():
	canclable = false
	get_parent().get_parent().spellmade = ""
	get_parent().get_parent().get_child(1).play("firebolt summon")

func Exit():
	spell = preload("res://scenes/firebolt.tscn")
	summon = spell.instantiate()
	summon.global_position = get_parent().get_parent().global_position
	add_child(summon)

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
	if _anim_name.count("firebolt summon"):
		Transitioned.emit(self,"summonfirebolt_recovery")
