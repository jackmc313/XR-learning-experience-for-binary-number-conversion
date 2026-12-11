
extends XROrigin3D

@onready var menu = $MenuPosition/Viewport2Din3D
@onready var challenge_mode = $MenuPosition/ChallengeMode
@onready var practice_mode = $MenuPosition/PracticeMode

var selected_conversion: String = ""

func _ready() -> void:
	$SoundManager/BackgroundMusic.play()
	menu.visible = true
	challenge_mode.visible = false
	practice_mode.visible = false
	$right/RightHandHumanoid2/RightHandHumanoid/Skeleton3D/tip5/Poke/PokeBody.body_contact_start.connect(_on_poke_body_contact_start)
	await get_tree().process_frame
	await get_tree().process_frame #allows the app to load so right viewpoint can be set
	position_menu()
	
func position_menu() -> void:
	var camera = $XRCamera3D
	var menu_position = $MenuPosition

	menu_position.global_position = camera.global_position + (-camera.global_basis.z * 0.4)
	menu_position.global_position.y = camera.global_position.y - 0.6
	menu_position.global_rotation.y = camera.global_rotation.y
	
func show_challenge_mode(conversion: String) -> void:
	selected_conversion = conversion
	menu.visible = false
	challenge_mode.visible = true
	practice_mode.visible = false
	print("Starting: ", selected_conversion)

func show_menu() -> void:
	$SoundManager/BackgroundMusic.play()
	challenge_mode.set_interaction_enabled(false)
	practice_mode.set_interaction_enabled(false)

	challenge_mode.visible = false
	practice_mode.visible = false
	menu.visible = true
	
func show_game_mode(mode: String, conversion: String) -> void:
	$SoundManager/BackgroundMusic.stop()
	selected_conversion = conversion

	menu.visible = false
	challenge_mode.visible = false
	practice_mode.visible = false

	challenge_mode.set_interaction_enabled(false)
	practice_mode.set_interaction_enabled(false)

	if mode == "practice":
		practice_mode.visible = true
		practice_mode.set_interaction_enabled(true)
		practice_mode.start_practice(conversion)
		print("Opening Practice Mode: ", conversion)

	elif mode == "challenge":
		challenge_mode.visible = true
		challenge_mode.set_interaction_enabled(true)
		challenge_mode.start_challenge(conversion)
		print("Opening Challenge Mode: ", conversion)
		
		
func _on_poke_body_contact_start(body: Node3D) -> void:
	if body.has_method("press"):
		body.press()
		print("Button poked: ", body.button_value)


func _on_background_music_finished() -> void:
	$SoundManager/BackgroundMusic.play()
