extends TextureRect


@export var anim : AnimatedSprite2D

func _ready() -> void:
	self.position =  Vector2(-640, -360)  
	filter_repeat()

func filter_repeat():
	var shader := Shader.new()
	shader.code = \
"""
shader_type canvas_item;

uniform sampler2D screen_texture :  filter_nearest;


void fragment() {
	vec2 uv = UV;
	vec4 color = texture(TEXTURE, UV);
	uv = fract(uv * 2.0);
	COLOR = texture(screen_texture, uv);
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = shader
	material = mat


func _process(delta: float) -> void:
	var tex := anim.sprite_frames.get_frame_texture(anim.animation, anim.frame)
	material.set_shader_parameter("screen_texture", tex)
