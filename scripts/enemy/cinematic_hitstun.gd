extends State
class_name enemycinematichitstun
var knockbackfactorlv1 = 50
var knockbackfactorlv2 = 100
var knockbackfactorlv3 = 200
var knockbackfactorlv4 = 400
var dist
var min_dist = 9999
var min_enemy
var directiontoclosestenemy

func get_closest_enemy():
	var players = get_tree().get_nodes_in_group("player") #finds every enemy
	for player in players: #repeats it for every enemy
		dist = get_parent().get_parent().position.distance_to(player.position) 
		if (dist < min_dist):
			min_dist = dist
			min_enemy = player
			directiontoclosestenemy = -(get_parent().get_parent().position - min_enemy.position).normalized() #normalizing it makes it actually show the direction
	return min_enemy
	@warning_ignore("unreachable_code")
	min_enemy = null


func Enter():
	get_parent().get_parent().get_parent().get_child(1).combo += 0.5
	get_parent().get_parent().get_child(0).play("hitstun")
	get_closest_enemy()

func Exit():
	pass

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	playerhitboxlvl = area
	if area.is_in_group("playerhitbox"):
		if area.is_in_group("cinematic_end"):
			print("good")
			Transitioned.emit(self,"enemyidle")
		else:
			Transitioned.emit(self,"enemycinematichitstun")
