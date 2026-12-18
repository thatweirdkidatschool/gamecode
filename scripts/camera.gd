extends Node2D
@export var combo = 0
var prevcombo = 0
var anim_name

func _process(_delta: float) -> void:
	$Node2D2/ProgressBar.value = get_parent().get_child(0).meter
	
	if combo < int(combo):
		print("baller")
		combo += 0.5
	if combo  != prevcombo:
		$AnimationPlayer.play("comboadd")
		prevcombo = int(combo)
	if prevcombo < combo:
		combo += 0.5
	if combo == 0:
		$Node2D/Label.text = ""
	else:
		$Node2D/Label.text = str(prevcombo)

@warning_ignore("shadowed_variable")
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "combofinish":
		combo = 0
		prevcombo = 0
	elif anim_name == "comboadd":
		$AnimationPlayer.play("combofinish")
