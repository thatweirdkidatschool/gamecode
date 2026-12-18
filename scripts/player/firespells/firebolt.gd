extends CharacterBody2D
var player
var dist
var min_dist = 9999
var min_enemy
var directiontoclosestenemy
@export var speed = 600

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_closest_enemy()
	look_at(directiontoclosestenemy)

func get_closest_enemy():
	var enemies = get_tree().get_nodes_in_group("enemies") #finds every enemy
	for enemy in enemies: #repeats it for every enemy
		dist = position.distance_to(enemy.position) 
		if (dist < min_dist):
			min_dist = dist
			min_enemy = enemy
			directiontoclosestenemy = -(global_position - min_enemy.global_position).normalized() #normalizing it makes it actually show the direction
	return min_enemy
	@warning_ignore("unreachable_code")
	min_enemy = null

func _physics_process(_delta: float) -> void:
	velocity = directiontoclosestenemy * speed
	move_and_slide()


func _on_timer_timeout() -> void:
	queue_free()



func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		get_parent().get_parent().get_parent().meter += 3
		get_child(0).set_deferred("monitoring",false)
		get_child(1).set_deferred("monitoring",false)
		get_child(1).hide()
