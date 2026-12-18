extends State
class_name playeridle
@export var player: CharacterBody2D

@export var playerspeed := 10

var move_direction : Vector2

func Enter():
	pass

func Physics_Update(_delta: float):
	if Input.is_action_just_pressed("casting1"):
		get_parent().get_parent().spellmade += "1"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting2"):
		get_parent().get_parent().spellmade += "2"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting3"):
		get_parent().get_parent().spellmade += "3"
		#print(spellmade)
	elif Input.is_action_just_pressed("casting4"):
		get_parent().get_parent().spellmade += "4"
		#print(spellmade)
	
	if Input.is_action_just_pressed("cast"):
		Transitioned.emit(self, "firespellcast")
	
	var input = Input.get_vector("left","right","up","down")
	if input.length() != 0:
		Transitioned.emit(self, "playermove") #switches to move 
