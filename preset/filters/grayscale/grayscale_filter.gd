class_name GrayscaleFilter
extends FilterComponentBase

@export var shader: Shader

func create_material() -> ShaderMaterial:
	var mat = ShaderMaterial.new()
	mat.shader = shader
	return mat

func on_frame_processing(_time: float, material: ShaderMaterial) -> void:
	if not material:
		return
	material.set_shader_parameter("u_mix_level", mix_level)

func get_editable_params() -> Array[Dictionary]:
	return [
		{"name": "mix_level", "label": "灰階混合度 (Mix)", "min": 0.0, "max": 1.0, "step": 0.01}
	]