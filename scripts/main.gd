extends Node2D

### VARIABLES ###

@export var texRect             : TextureRect
@export var BPM_Line_Edit       : LineEdit
@export var file_dialog_texture : FileDialog
@export var color_rect          : ColorRect
@export var color_rect_previz   : ColorRect

#flash
@export var timer               : Timer
@export var timer_slider        : HSlider
@export var timer_line_edit     : LineEdit
var flash = false

### FUNCTIONS ###

func _ready() -> void:
	EVENTS.code_pushed.connect(_on_code_pushed)
	file_dialog_texture.always_on_top = true
	apply_shader()
	bpm_changed()
	timer_slider.value = timer.wait_time
	timer_line_edit.text = str(timer_slider.value)

func _on_code_pushed(code: String) -> void:
	texRect.material.shader.code = code
	apply_shader()

func bpm_changed():
	GLOBAL.BPM = BPM_Line_Edit.text
	var bpmfloat = GLOBAL.BPM 
	var mat := texRect.material as ShaderMaterial
	mat.set_shader_parameter("BPM", bpmfloat)
	print("BPM submitted")
	print("BPM value", GLOBAL.BPM)

func _on_bpm_line_edit_text_submitted(new_text: String) -> void:
	bpm_changed()
	EVENTS.BPM_changed.emit(new_text)

func _on_import_tex_but_pressed() -> void:
	file_dialog_texture.show()

func _on_file_dialog_texture_file_selected(path: String) -> void:
	var texture = Image.load_from_file(path)
	texRect.texture = ImageTexture.create_from_image(texture)

func apply_shader():
	var shader: Shader = SHADERBUILDER.make_shader(GLOBAL.ShaderFrag)
	var mat := ShaderMaterial.new()
	mat.shader = shader               
	texRect.material = mat          


### FLASH ###
var timerstart = false

func _on_button_pressed() -> void:
	#var timer
	if timerstart:
		pass
	else:
		color_rect.visible = true
		timer.start()
		timerstart = true

func _on_timer_timeout() -> void:
	color_rect.visible = false
	timeout_timeout.emit()
	timerstart = false

signal timeout_timeout

func _on_r_slider_value_changed(value: float) -> void:
	color_rect.color.r = value
	color_rect_previz.color.r = value

func _on_g_slider_value_changed(value: float) -> void:
	color_rect.color.g = value
	color_rect_previz.color.g = value

func _on_b_slider_value_changed(value: float) -> void:
	color_rect.color.b = value
	color_rect_previz.color.b = value


func _on_check_button_toggled(toggled_on: bool) -> void:
	if flash == false:
		flash = true
	else :
		flash = false
	
	while flash == true:
		color_rect.visible = true
		timer.start()
		await timeout_timeout
		timer.start()
		await timeout_timeout


func _on_timer_slider_value_changed(value: float) -> void:
	timer_line_edit.text = str(value)
	timer.wait_time = value


func _on_timer_line_text_changed(new_text: String) -> void:
	pass # Replace with function body.
