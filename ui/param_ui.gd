extends VBoxContainer

func show_component_params(component: ComponentBase) -> void:
	# 清空舊的 UI
	for child in get_children():
		child.queue_free()
		
	if not component:
		return
		
	var params = component.get_editable_params()
	for p in params:
		var param_name: String = p["name"]
		var current_val: float = component.get(param_name)
		
		# 標題與數值顯示
		var label = Label.new()
		label.text = "%s: %.2f" % [p["label"], current_val]
		add_child(label)
		
		# 滑桿
		var slider = HSlider.new()
		slider.min_value = p["min"]
		slider.max_value = p["max"]
		slider.step = p["step"]
		slider.value = current_val
		
		# 數值變動時直接寫回 Resource
		slider.value_changed.connect(func(new_val: float):
			component.set(param_name, new_val)
			label.text = "%s: %.2f" % [p["label"], new_val]
		)
		add_child(slider)
