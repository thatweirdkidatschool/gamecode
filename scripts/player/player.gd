extends CharacterBody2D
var dist
var min_dist = 9999
var min_enemy
var directiontoclosestenemy
var meter = 50
var spellmade = ""
@onready var pause_menu = $"../Node2D/pause"
@onready var paused = false

func _ready() -> void:
	pause_menu.hide()
	Engine.time_scale = 1

func get_closest_enemy():
	var enemies = get_tree().get_nodes_in_group("enemies") #finds every enemy
	for enemy in enemies: #repeats it for every enemy
		dist = position.distance_to(enemy.position) 
		if (dist < min_dist):
			min_dist = dist
			min_enemy = enemy
			directiontoclosestenemy = -(global_position - min_enemy.global_position).normalized()
	return min_enemy
	@warning_ignore("unreachable_code")
	min_enemy = null

func pausemenu():
	if paused:
		pause_menu.hide()
		Engine.time_scale = 1
	else:
		pause_menu.show()
		Engine.time_scale = 0
	
	paused = !paused

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		pausemenu()

func _physics_process(_delta: float) -> void:
	if meter > 100:
		meter = 100
	
	get_closest_enemy()
	look_at(min_enemy.global_position)
	min_dist = 9999


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		meter += 3
