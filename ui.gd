extends Control

@onready var cube = load("res://block.tscn")
@onready var circle = load("res://circle.tscn")



func _on_cube_button_down() -> void:
	var c = cube.instantiate()
	$"..".add_child(c)

func _on_circle_button_down() -> void:
	var r = circle.instantiate()
	$"..".add_child(r)
