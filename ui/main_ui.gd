extends Control

@onready var preview_ui: Control = $MarginContainer/HBoxContainer/VBoxContainer2/PreviewUi
@onready var param_ui: VBoxContainer = $MarginContainer/HBoxContainer/VBoxContainer2/ParamUi

# 先用 export 綁定定值，之後可以改成由 main_editor 動態切換
@export var default_video: ColorNoiseVideo # 拖入 color_noise_video.tres
@export var default_filter: GrayscaleFilter # 拖入 grayscale.tres

func _ready() -> void:
	# 1. 套用影片與濾鏡到預覽區
	preview_ui.set_video(default_video)
	preview_ui.set_filter(default_filter)
	
	# 2. 預設在右側顯示濾鏡參數（你也可以在 main_editor 做兩個按鈕來切換顯示 video 或 filter）
	param_ui.show_component_params(default_filter)

# 之後可以接給 main_editor 裡的按鈕訊號
func _on_select_video_button_pressed() -> void:
	param_ui.show_component_params(default_video)

func _on_select_filter_button_pressed() -> void:
	param_ui.show_component_params(default_filter)
