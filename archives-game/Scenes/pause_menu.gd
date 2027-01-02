extends CanvasLayer

@onready var sens_slider: HSlider = $"Control/PanelUI/PanelContainer/sliders/VBoxContainer slider/Sensitivity"

@onready var fov_slider: HSlider = $"Control/PanelUI/PanelContainer/sliders/VBoxContainer slider/FOV"

@onready var sens_text: Label = $"Control/PanelUI/PanelContainer/sens text/VBoxContainer text/sens text label"

@onready var fov_text: Label = $"Control/PanelUI/PanelContainer/fov text/VBoxContainer text/fov text label"

@onready var child_control: = $Control

var fade_duration: float = .1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	fov_slider.min_value = GlobalNodes.fov_min
	fov_slider.max_value = GlobalNodes.fov_max
	sens_slider.min_value = GlobalNodes.sens_min
	sens_slider.max_value = GlobalNodes.sens_max

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if (Input.is_action_just_pressed("pause")):	
		if (get_tree().paused == true):
			resume()
		else:
			pause()
	
	GlobalNodes.sensitivity_slider = sens_slider.value
	GlobalNodes.fov_slider = fov_slider.value
	
	sens_text.text = "Sensitvity: " + str(sens_slider.value)
	fov_text.text = "FOV: " + str(fov_slider.value)

func pause():
	get_tree().paused = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	child_control.modulate.a = 0
	show()
	var tween: Tween = self.create_tween()
	tween.tween_property(child_control,"modulate:a",1,fade_duration)
	await tween.finished
	child_control.modulate.a = 1

	
func resume():
	get_tree().paused = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	child_control.modulate.a = 1
	var tween: Tween = self.create_tween()
	tween.tween_property(child_control,"modulate:a",0,fade_duration)
	await tween.finished
	child_control.modulate.a = 0
	hide()

func reset():
	get_tree().reload_current_scene()
	pass
	
func quit():
	get_tree().quit()
	pass


func _on_resume_pressed() -> void:
	resume()
	pass # Replace with function body.


func _on_reset_pressed() -> void:
	reset()
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	quit()
