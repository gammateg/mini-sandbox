extends RigidBody3D

var is_mouse_entered = false

var mouse_pos

var scr_size = Vector2(ProjectSettings.get_setting("display/window/size/viewport_width"),ProjectSettings.get_setting("display/window/size/viewport_height"))

func _physics_process(delta: float) -> void:
	mouse_pos = get_viewport().get_mouse_position()
	if(is_mouse_entered and Input.is_action_pressed("mouse_left")):
		position = Vector3(
		(mouse_pos.x-scr_size.x/2)/scr_size.x*2,
		-(mouse_pos.y-scr_size.y/2)/scr_size.y,
		position.z
		)
		linear_velocity = Vector3.ZERO
	
	print(position)

func _on_mouse_entered() -> void:
	is_mouse_entered = true

func _on_mouse_exited() -> void:
	is_mouse_entered = false
