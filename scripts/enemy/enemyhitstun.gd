extends State
class_name enemyhitstun
var knockbackfactorlv1 = 100
var knockbackfactorlv2 = 200
var knockbackfactorlv3 = 300
var knockbackfactorlv4 = 400


func Enter():
	get_parent().get_parent().get_parent().get_child(1).combo += 0.5
	get_parent().get_parent().get_child(0).play("hitstun")
func Exit():
	pass

func Update(_delta: float):
	if playerhitboxlvl.is_in_group("lv1"):
		get_parent().get_parent().velocity = get_parent().get_parent().directiontoclosestenemy * knockbackfactorlv1
	elif playerhitboxlvl.is_in_group("lv2"):
		get_parent().get_parent().velocity = get_parent().get_parent().directiontoclosestenemy * knockbackfactorlv2
	elif playerhitboxlvl.is_in_group("lv3"):
		get_parent().get_parent().velocity = get_parent().get_parent().directiontoclosestenemy * knockbackfactorlv3
	elif playerhitboxlvl.is_in_group("lv4"):
		get_parent().get_parent().velocity = get_parent().get_parent().directiontoclosestenemy * knockbackfactorlv4
	get_parent().get_parent().move_and_slide()

func Physics_Update(_delta: float):
	pass

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name.count("hitstun"):
		Transitioned.emit(self,"enemyidle")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("playerhitbox"):
		playerhitboxlvl = area
		Transitioned.emit(self,"enemyhitstun")
