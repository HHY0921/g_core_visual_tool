class_name VideoComponentBase
extends ComponentBase

@export var shader: Shader

func create_material() -> ShaderMaterial:
	var mat = ShaderMaterial.new()
	mat.shader = shader
	return mat

func on_frame_processing(_time: float, _material: ShaderMaterial) -> void:
	pass