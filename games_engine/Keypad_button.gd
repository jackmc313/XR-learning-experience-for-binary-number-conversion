extends StaticBody3D

@export var button_value: String = ""

signal button_pressed(value: String)

@onready var button_mesh: MeshInstance3D = $MeshInstance3D

var original_scale: Vector3
var can_press: bool = true

func _ready() -> void:
	original_scale = button_mesh.scale

func press() -> void:
	if not can_press:
		return

	can_press = false

	var sound_manager = get_tree().current_scene.get_node("XROrigin3D/SoundManager")
	sound_manager.get_node("ButtonSound").play()
	
	button_pressed.emit(button_value)

	# Visually compress the button
	button_mesh.scale.z = original_scale.z * 0.6

	await get_tree().create_timer(0.15).timeout

	# Restore the button
	button_mesh.scale = original_scale

	# Prevent accidental repeated presses
	await get_tree().create_timer(0.2).timeout
	can_press = true
