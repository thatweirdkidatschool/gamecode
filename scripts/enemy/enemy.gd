extends CharacterBody2D
var dist
var min_enemy
var directiontoclosestenemy

func get_closest_enemy():
	var players = get_tree().get_nodes_in_group("player") #finds every enemy
	for player in players: #repeats it for every enemy
		dist = position.distance_to(player.position) 
		min_enemy = player
		directiontoclosestenemy = (position - min_enemy.position).normalized() #normalizing it makes it actually show the direction
	return min_enemy
	@warning_ignore("unreachable_code")
	min_enemy = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(_delta: float) -> void:
	get_closest_enemy()
