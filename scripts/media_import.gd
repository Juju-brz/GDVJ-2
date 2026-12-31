extends Node2D


#### VARIABLES ####

## IMPORT MEDIA ##
var instances: Array = []  #All media imported
#const TARGET_SIZE := 200.0 

@export var file_dialog_image : FileDialog
@export var file_dialog_video : FileDialog

const MediaScene = preload("res://scenes/media.tscn")
const AnimScene  = preload("res://scenes/Animation.tscn")
const fxScene    = preload("res://scenes/fx.tscn")

var boutonComp = false
var buttonid = null
var tableid  = null

### FUNCTIONS ###

func _ready() -> void:
	file_dialog_image.file_selected.connect(on_file_selected)
	file_dialog_video.dir_selected.connect(on_dir_selected)
	EVENTS.button_compo.connect(_on_button_compo_video_pressed)
	
	file_dialog_image.always_on_top = true
	file_dialog_video.always_on_top = true

func open_file_dialog_image():
	file_dialog_image.show()

func on_file_selected(path: String) -> void:
	var image = Image.load_from_file(path)
	var texture = ImageTexture.create_from_image(image)
	var new_instance = MediaScene.instantiate()
	add_child(new_instance)
	var sprite_node = null
	if new_instance is Sprite2D:
		sprite_node = new_instance
	elif new_instance.has_node("Sprite2D"):
		sprite_node = new_instance.get_node("Sprite2D")
	
	if sprite_node:
		sprite_node.texture = texture
		sprite_node.centered = true
	
		var img_size = image.get_size()
		var max_dimension = max(img_size.x , img_size.y)
		var scale_factor = 200.0 / max_dimension
		new_instance.scale = Vector2(scale_factor, scale_factor)
	else:
		new_instance.queue_free()
		return
	
	if new_instance is Node2D:
		var screen_size = get_viewport_rect().size
		new_instance.position = screen_size * 0.5
	
	instances.append(new_instance)
	print("id ", new_instance.next_id)

func on_dir_selected(dir : String): 
	var files: Array = Array(DirAccess.get_files_at(dir)).filter(
		func(f): return f.get_extension().to_lower() in ["png", "jpg", "jpeg", "webp"]
	)
	files.sort_custom(func(a, b): return a.naturalnocasecmp_to(b) < 0)
	files = files.map(func(f): return dir.path_join(f))

	var textures: Array = []
	textures.resize(files.size())
	
	### DONT FREEZE SCREEN  BEGIN ###
	var task_id := WorkerThreadPool.add_group_task(
		func(i):
			var img := Image.load_from_file(files[i])
			if img != null and not img.is_empty():
				textures[i] = ImageTexture.create_from_image(img),
		files.size()
	)
	
	while not WorkerThreadPool.is_group_task_completed(task_id):
		await get_tree().process_frame
	WorkerThreadPool.wait_for_group_task_completion(task_id)
	
	### DONT FREEZE SCREEN END ###
	
	var frames := SpriteFrames.new()
	frames.set_animation_speed("default", 24)
	for tex in textures:
		if tex != null:
			frames.add_frame("default", tex)
	
	## CREATE INSTANCE ##
	var new_instance = AnimScene.instantiate()
	add_child(new_instance)
	new_instance.sprite_frames = frames
	
	new_instance.position = Vector2(640, 360)  ### BUG HERE with mirror filter
	print("new animation position ", new_instance.position)
	
	# to change #
	new_instance.play("default")
	new_instance.hide()
	## FOR COMPOSITION ##
	if boutonComp == true:
		EVENTS.delete_media.emit(buttonid)
		EVENTS.deactive_change_color.emit(buttonid)
		EVENTS.reset_button_variables.emit(buttonid)
		var texture = new_instance.sprite.sprite_frames.get_frame_texture("default", 0)
		EVENTS.add_button_compo_icon.emit(buttonid, texture)
		EVENTS.add_id_media.emit(buttonid, tableid)
		EVENTS.check_loop_blend_mode.emit(tableid)
		boutonComp = false

func _on_button_image_pressed() -> void:
	open_file_dialog_image()

func _on_button_video_pressed() -> void:
	file_dialog_video.show()

func _on_button_compo_video_pressed(id, tableId) -> void:
	file_dialog_video.show()
	boutonComp = true
	buttonid = id
	tableid = tableId


### TEST ###

#func _input(event: InputEvent) -> void:
	#if Input.is_action_just_pressed("FX_import"):
		#var b = fxScene.instantiate()
		#add_child(b)
