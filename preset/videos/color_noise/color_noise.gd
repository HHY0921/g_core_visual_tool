class_name ColorNoiseVideo
extends VideoComponentBase

@export var noise_scale: float = 40.0
@export var speed: float = 8.0
@export_range(0.0, 1.0) var color_intensity: float = 1.0

func on_frame_processing(time: float, material: ShaderMaterial) -> void:
	if not material:
		return
	material.set_shader_parameter("u_time", time)
	material.set_shader_parameter("u_scale", noise_scale)
	material.set_shader_parameter("u_speed", speed)
	material.set_shader_parameter("u_color_intensity", color_intensity)

func get_editable_params() -> Array[Dictionary]:
	return [
		{"name": "noise_scale", "label": "雜訊密度 (Scale)", "min": 5.0, "max": 200.0, "step": 1.0},
		{"name": "speed", "label": "變化速度 (Speed)", "min": 0.0, "max": 30.0, "step": 0.5},
		{"name": "color_intensity", "label": "色彩強度 (Color)", "min": 0.0, "max": 1.0, "step": 0.01}
	]
