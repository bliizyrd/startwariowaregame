extends CanvasLayer


func _ready() -> void:
	visible = DisplayServer.is_touchscreen_available() \
		or OS.has_feature("web_android") \
		or OS.has_feature("web_ios")
