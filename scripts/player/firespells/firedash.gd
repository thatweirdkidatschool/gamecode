extends State
class_name firedash_action
var enemybox
@export var dashfactor = 150000
var summon
var spell
var dist
var min_dist = 9999
var min_enemy
var directiontoclosestenemy

func get_closest_enemy():
	var enemies = get_tree().get_nodes_in_group("enemies") #finds every enemy
	for enemy in enemies: #repeats it for every enemy
		dist = get_parent().get_parent().position.distance_to(enemy.position) 
		if (dist < min_dist):
			min_dist = dist
			min_enemy = enemy
			directiontoclosestenemy = -(get_parent().get_parent().global_position - min_enemy.global_position).normalized()
	return min_enemy
	@warning_ignore("unreachable_code")
	min_enemy = null

func Enter():
	get_parent().get_parent().spellmade = ""
	canclable = false
	get_closest_enemy()
	get_parent().get_parent().get_child(1).play("firedash")

func Exit():
	min_dist = 9999

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	get_parent().get_parent().velocity = directiontoclosestenemy * 1000
	get_parent().get_parent().move_and_slide()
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
	if _anim_name.count("firedash"):
		Transitioned.emit(self,"firedash_recovery")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
			Transitioned.emit(self,"firedash_explosion")
			canclable = true
