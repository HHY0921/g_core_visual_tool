extends Control

@export var render_size: Vector2i = Vector2i(512, 512)

var current_video: VideoComponentBase
var current_filter: FilterComponentBase # 請對應你的 class_name

var video_viewport: SubViewport
var video_rect: ColorRect
var video_material: ShaderMaterial

var filter_viewport: SubViewport
var filter_rect: TextureRect
var filter_material: ShaderMaterial

var display_rect: TextureRect
var current_time: float = 0.0

func _ready() -> void:
	_setup_pipeline()

func _setup_pipeline() -> void:
	# 1. 建立影片來源 Viewport
	video_viewport = SubViewport.new()
	video_viewport.size = render_size
	video_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(video_viewport)
	
	video_rect = ColorRect.new()
	video_rect.size = render_size
	video_viewport.add_child(video_rect)
	
	# 2. 建立濾鏡處理 Viewport
	filter_viewport = SubViewport.new()
	filter_viewport.size = render_size
	filter_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(filter_viewport)
	
	filter_rect = TextureRect.new()
	filter_rect.size = render_size
	filter_rect.texture = video_viewport.get_texture() # 接收上一步的輸出
	filter_viewport.add_child(filter_rect)
	
	# 3. 建立最終顯示在 preview_ui 上的畫面
	display_rect = TextureRect.new()
	display_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	display_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	display_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	display_rect.texture = filter_viewport.get_texture()
	add_child(display_rect)

func set_video(video: VideoComponentBase) -> void:
	current_video = video
	if current_video:
		video_material = current_video.create_material()
		video_rect.material = video_material

func set_filter(filter: FilterComponentBase) -> void:
	current_filter = filter
	if current_filter:
		filter_material = current_filter.create_material()
		filter_rect.material = filter_material
	else:
		filter_rect.material = null

func _process(delta: float) -> void:
	current_time += delta
	if current_video and video_material:
		current_video.on_frame_processing(current_time, video_material)
	if current_filter and filter_material:
		current_filter.on_frame_processing(current_time, filter_material)
