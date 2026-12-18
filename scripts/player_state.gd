extends Node
class_name State #this sets up the states

@warning_ignore("unused_signal")
signal Transitioned #every time you want to leave a state call this signal 
static var spellmade = "" #static variables stay the same while under the class name 
static var canclable = false
static var playerhitboxlvl

func Enter():
	pass

func Exit():
	pass

func Update(_delta: float):
	pass

func Physics_Update(_delta: float):
	pass

#they all have pass as i dont want to do anything with this script its kinda just the god of all the scripts 
# to change state, type "transitioned.emit(self, "[statename]")"
