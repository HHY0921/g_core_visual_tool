class_name ComponentBase
extends Resource

@export var duration: float = 1.0
@export var start_time: float = 0.5

func on_start():
	pass


func on_end():
	pass

func on_frame_processing(time: float, material: ShaderMaterial) -> void:
	pass

func get_editable_params() -> Array[Dictionary]:
	return []