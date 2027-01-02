extends Node


var player: Player = null 

#var main_ui: MainUI = null

#var diag_ui: CanvasLayer = null

var sensitivity_slider: float

var fov_slider: float

var sens_min: float = 1

var sens_max: float = 10

var fov_min: float = 65.0

var fov_max: float = 90.0

func PausePlayerControl() -> void:
	player.set_process(false)
	player.set_physics_process(false)
	player.set_process_input(false)
	player.set_process_unhandled_input(false)

func ResumePlayerControl() -> void:
	player.set_process(true)
	player.set_physics_process(true)
	player.set_process_input(true)
	player.set_process_unhandled_input(true)
