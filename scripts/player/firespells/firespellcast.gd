extends State
class_name firespellcast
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
			directiontoclosestenemy = -(get_parent().get_parent().global_position - min_enemy.global_position)/abs(get_parent().get_parent().global_position - min_enemy.global_position)
	return min_enemy
	@warning_ignore("unreachable_code")
	min_enemy = null

func Enter():
	get_closest_enemy()

func Exit():
	min_dist = 9999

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
	
	if get_parent().get_parent().spellmade == "":
		Transitioned.emit(self, "firejab_action")
	elif get_parent().get_parent().spellmade == "1":
		Transitioned.emit(self, "summonfirebolt")
	elif get_parent().get_parent().spellmade  == "2":
		Transitioned.emit(self, "firedash_action")
	elif get_parent().get_parent().spellmade  == "3":
		Transitioned.emit(self, "fireloop")
	elif get_parent().get_parent().spellmade  == "23":
		Transitioned.emit(self, "dp")
	elif get_parent().get_parent().spellmade == "234" and get_parent().get_parent().meter >= 50:
		Transitioned.emit(self, "busterwulf")
	else:
		get_parent().get_parent().spellmade = ""
		Transitioned.emit(self, "playeridle")
