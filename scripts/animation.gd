extends AnimatedSprite2D


### VARIABLES ###

var is_dragging := false
var drag_offset := Vector2.ZERO

var is_selected := false
@onready var sprite
var zoom_mode = false
var lock = true
var hidebool : bool = true
const  FX = preload("res://scenes/fx.tscn")
## id ##
var id  = null
var idtable = null

## Playlist ##
var loop = 1
var turn = 1
var play_playlist = false
var playlist_active = false

#### FUNCTIONS ####

func _init():
	EVENTS.add_id_media.connect(assign_id)

	if playlist_active == true:
		anim_stop(idtable)

func assign_id(buttonid, CompoId):
	if id != null:
		pass
	else:
		id = buttonid
		idtable = CompoId
		#print( "Scene Animation" ,"id image ", id, " "," id table " , idtable)

func _ready():
	EVENTS.play_media.connect(play_media)
	EVENTS.lock_media.connect(lock_media)
	EVENTS.delete_media.connect(delete_image)
	EVENTS.anim_stop.connect(anim_stop)
	EVENTS.anim_play.connect(play_anim_in_playlist)
	EVENTS.loop_time.connect(new_loop_time)
	EVENTS.exit_playlist.connect(exit_playlist)
	EVENTS.change_blend_mode.connect(change_blend_mode)
	EVENTS.checkloop_blend_mode_answer.connect(apply_table_option)
	#EVENTS.send_filter.connect(apply_filter)
	#EVENTS.active_filter.connect(apply_filter)
	#EVENTS.filter_option.connect(filter_option)
	EVENTS.active_filter.connect(create_filter)
	
	sprite = self
	set_process_input(true)

func _input(event):
	if Input.is_action_just_pressed("media_change_mode"):
		if zoom_mode == true:
			zoom_mode = false
		else:
			zoom_mode = true
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if get_sprite_rect().has_point(to_local(event.position)):
				is_selected = true
				is_dragging = true
				drag_offset = global_position - get_global_mouse_position()
			else:
				is_selected = false 
		else:
			is_dragging = false
		
	if is_selected:
		if Input.is_action_just_pressed("media_lock"):
			EVENTS.lock_media_shortcut.emit(id)
			if lock == true:
				#EVENTS.lock_media.emit()
				lock = false
			else:
				lock = true
		
		if lock == true:
			pass
		else:
			input_unlock(event)

func input_unlock(event):
	if Input.is_action_pressed("media_zoom_in"):
		scale += Vector2(0.05, 0.05)  
	elif Input.is_action_pressed("media_zoom_out"):
		scale -= Vector2(0.05, 0.05)
		scale = scale.clamp(Vector2(0.1, 0.1), Vector2(10, 10)) 

	if zoom_mode == false:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			rotation += 0.05
		elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			rotation -= 0.05
	if zoom_mode == true:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			scale += Vector2(0.05, 0.05)  
		elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			scale -= Vector2(0.05, 0.05)
			scale = scale.clamp(Vector2(0.1, 0.1), Vector2(10, 10))  #Limit Size
	if Input.is_action_just_pressed("media_front"):
		bring_to_front()
	if Input.is_action_just_pressed("media_back"):
		send_to_back()
	
	if Input.is_action_just_pressed("media_delete"):
		delete_image(id)

func _process(delta):
	if is_dragging:
		if lock == true:
			pass
		else:
			global_position = get_global_mouse_position() + drag_offset
	
	#if mirror_filter_active == true:
		#mirror_filter_process()

func bring_to_front() -> void:
	get_parent().move_child(self, -1)

func send_to_back() -> void:
	get_parent().move_child(self, +1)  

func get_sprite_rect() -> Rect2:
	if sprite_frames == null:
		return Rect2()
	var tex := sprite_frames.get_frame_texture(animation, frame)
	#tex.Vector2(200.0, 200.0)
	if tex == null:
		return Rect2()
	var size := tex.get_size()
	var top_left := -size * 0.5 if centered else Vector2.ZERO
	return Rect2(top_left + offset, size)

func deactive_color(idTableImport):
	if idtable != idTableImport:
		pass
	else:
		EVENTS.deactive_change_color.emit(id)
		playlist_active = false

### BUTTON OPTION FUNCS ###
func play_media(buttonid):
	if buttonid != id:
		pass
	else:
		if hidebool == false:
			self.visible = false
			hidebool = true
			self.stop()
		else:
			self.visible = true
			hidebool = false
			self.play()

func lock_media(buttonid):
	if buttonid != id:
		pass
	else:
		if lock == true:
			lock = false
		else:
			lock = true

func delete_image(buttonid):
	if buttonid != id:
		pass
	else:
		queue_free()
		EVENTS.delete_button_icon.emit(buttonid)

func anim_stop(idtableImport):
	if idtable != idtableImport:
		print("stop anim pass ", idtable)
		pass
	else:
		self.stop()
		self.visible  = false
		play_playlist = false
		lock          = true
		EVENTS.deactive_change_color.emit(id)


#### PLAYLIST ###
func play_anim_in_playlist(idArray, idTableImport, loopTimeImport):
	if idArray != id || idtable != idTableImport:
		pass
	else:
		loop = loopTimeImport
		playlist_active = true
		self.visible = true
		self.play()
		play_playlist = true
		lock = false
		EVENTS.active_change_color.emit(id)

func _on_animation_looped() -> void:
	if playlist_active == true:
		if turn >= loop:
			EVENTS.anim_finish.emit(idtable, id)
			anim_stop(idtable)
			turn = 1
		else:
			turn += 1

func new_loop_time(looptime : int, idTableImport):
	if idtable != idTableImport:
		pass
	else:
		loop = looptime

func exit_playlist(idTableImport):
	if idtable != idTableImport:
		pass
	else:
		anim_stop(idtable)
		playlist_active = false
		play_playlist = false
		deactive_color(idtable)


### BLEND MODE ###
func change_blend_mode(index, idtableImport):
	if idtable != idtableImport:
		pass
	else:
		blend_mode_condition(index)

func apply_table_option(idtableimport, looptimeImport, blendmode):
	if idtable != idtableimport:
		pass
	else:
		loop = looptimeImport
		blend_mode_condition(blendmode)

func blend_mode_condition(index):
	if index == 0:
		blend_mode_multiply()
	if index == 1:
		blend_mode_overlay()
	if index == 2:
		blend_mode_add()
	if index == 3:
		blend_mode_normal()
	if index == 4:
		blend_mode_sub()


## BLEND MODE ##
func blend_mode_multiply():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;
render_mode blend_mul;

vec3 bm_multiply(vec4 blend) {
	return mix(vec3(1.0), blend.rgb, blend.a);
}

void fragment() {
	//vec4 color = texture(TEXTURE, UV);
	vec4 c = texture(TEXTURE, UV);
	COLOR = vec4(bm_multiply(c), 1.0);
	//COLOR += tan(c * 1.618);
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat
	#SHADERBUILDER.libs_text = SHADERBUILDER.load_libs()
	#filter_edge_detection()
	#filter_repeat()

func blend_mode_overlay():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;
render_mode blend_mul;

vec3  bm_overlay(vec4 blend) {
	return mix(vec3(1.0), blend.rgb, blend.a *0.5);
}

void fragment() {
	vec4 b = texture(TEXTURE, UV);
	vec3 color = bm_overlay(b);
	COLOR = vec4(color, 1.0);
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat

func blend_mode_darken():
	var shader := Shader.new()
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat

func blend_mode_add():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;
render_mode blend_add;

vec3 bm_add(vec4 blend) {
	return mix(vec3(0.0), blend.rgb, blend.a);
}

void fragment() {
	vec4 b = texture(TEXTURE, UV);
	vec3 color = bm_add(b);
	COLOR = vec4(color, 1.0);
 }
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat

func blend_mode_normal():
	var mat := ShaderMaterial.new()
	material = mat
	#filter_edge_detection()
	#filter_repeat()
	#filter_edge_detection() 
	#SHADERBUILDER.libs_text = SHADERBUILDER.load_libs()

func blend_mode_sub():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;
render_mode blend_sub;

vec3 bm_add(vec4 blend) {
	return mix(vec3(0.0), blend.rgb, blend.a);
}

void fragment() {
	vec4 b = texture(TEXTURE, UV);
	vec3 color = bm_add(b);
	COLOR = vec4(color, 1.0);
 }
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat


## FILTER  ##
#
#func apply_filter(idtableImport, index):
	##if idtable != idtableImport:
		##pass
	##else:
		#if index == 0:
			#filter_repeat()
			#print("filter_repeat")
		#if index == 1:
			#filter_edge_detection()
#
#var d
#var mirror_filter_active = false
#
#func mirror_filter():
	#d = sprite.duplicate()
	#add_child(d)
	##sprite.play()
	#d.position = Vector2(640, 360)
	##d.position = sprite.position
	#d.play()
	#mirror_filter_active = true
#
#func mirror_filter_process():
	#d.flip_h = true
	##d.position.y = sprite.position.y * (1)
	#d.position.x = sprite.position.x * (1)
#
#func mirror_filter_exist():
	#d.queue_free()
	#mirror_filter_active = false
#
#
#func filter_repeat():
	#var shader := Shader.new()
	#shader.code = \
#"""
#shader_type canvas_item;
#
#uniform float repeat = 2.0;
#
#void fragment() {
	#vec4 color = texture(TEXTURE, fract(UV * repeat));
	#COLOR = color ;
#}
#"""
	#var mat := ShaderMaterial.new()
	#mat.shader = shader
	#material = mat
#
#func filter_edge_detection():
	#var shader := Shader.new()
	#shader.code = """
#shader_type canvas_item;
#
#void fragment() {
	#vec4 color = texture(TEXTURE, UV);
	#COLOR = tan(color * 1.618);  // / sin(UV.x + TIME) ); //* 50.0;
#}
#"""
	#var mat := ShaderMaterial.new()
	#mat.shader = shader
	#material = mat
#
#func filter_option(idtableImport, value):
	#if idtable != idtableImport:
		#pass
	#else:
		#print("change value repeat")
		#var mat := self.material as ShaderMaterial
		#mat.set_shader_parameter("repeat", value)
#
#
func create_filter(idImport, index):
	if idtable != idImport:
		pass
	else:
		var b = FX.instantiate()
		b.id = idtable
		b.index = index
		b.anim = self
		b.position =  Vector2(-640, -360)  
		add_child(b)
