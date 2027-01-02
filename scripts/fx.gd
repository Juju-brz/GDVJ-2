extends TextureRect

var id  = 0
var index = 0
@export var anim : AnimatedSprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EVENTS.deactive_filter.connect(delete_filter)
	if index == 0:
		filter_repeat()
	if index == 1:
		filter_edge_detection()
	if index == 2:
		filter_bug()


func _process(delta: float) -> void:
	var tex := anim.sprite_frames.get_frame_texture(anim.animation, anim.frame)
	material.set_shader_parameter("screen_texture", tex)


func delete_filter(idtable, indexImport):
	if id != idtable && index != indexImport:
		pass
	else:
		queue_free()

func filter_list(idImport, index):
	print("alors c'est comme ça")
	if id != idImport:
		pass
	else:
		
		if index == 0:
			filter_repeat()
		if index == 1:
			pass
			print("index", index)
		if index == 2:
			print("alors  ça bbug")
			filter_bug()
			self.visible = true

func filter_repeat():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;


void fragment() {
	vec2 uv = UV;
	vec4 color = texture(TEXTURE, UV);
	uv = fract(uv * 4.0);
	COLOR = texture(screen_texture, uv);
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat

func filter_bug():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;

uniform float escala_pixel : hint_range(1.0, 100.0) = 15.0;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;

void fragment() {
	vec2 uv = SCREEN_UV;
	
	vec2 screen_size = vec2(textureSize(screen_texture, 0));
	
	vec2 grid = screen_size / escala_pixel;
	uv = floor(uv * grid) / grid;
	
	COLOR = texture(screen_texture, uv);
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat

func change_filter_bug():
	var mat := self.material as ShaderMaterial
	var test
	mat.set_shader_parameter("escala_pixel", test)

func filter_edge_detection():
	var shader := Shader.new()
	shader.code = """
shader_type canvas_item;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	COLOR = tan(color * 1.618);  // / sin(UV.x + TIME) ); //* 50.0;
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat
