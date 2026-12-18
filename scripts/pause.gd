extends Control
@onready var main = $"../../"

func _on_resume_pressed() -> void:
	get_parent().get_parent().get_child(0).pausemenu()


func _on_returntomenu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/test_feild.tscn")
