extends State
class_name busterwulf_ended
var enemybox
@export var dashfactor = 25
var summon
var spell

func Enter():
	get_parent().get_parent().get_child(2).remove_from_group("lv4")
	get_parent().get_parent().get_child(2).remove_from_group("lv1")
	get_parent().get_parent().get_child(1).play("busterwolfending")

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
	if _anim_name.count("busterwolfending"):
		Transitioned.emit(self,"playeridle")
