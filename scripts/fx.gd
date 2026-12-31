extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	filter_bug()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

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
