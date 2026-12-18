extends State
class_name busterwulf_cinematic
var enemybox
var busterhit
@export var dashfactor = 5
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
	get_parent().get_parent().get_child(2).add_to_group("lv1")
	busterhit = 0
	get_closest_enemy()
	get_parent().get_parent().get_child(1).play("busterwolf_anim")

func Exit():
	min_dist = 9999

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	get_parent().get_parent().velocity = directiontoclosestenemy * dashfactor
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
		#print(spellmade)e)

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	if _anim_name.count("busterwolf_anim"):
		busterhit = 1
		Transitioned.emit(self,"busterwulf_ending")


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies") and busterhit == 0:
		get_parent().get_parent().meter -= 3
