extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(ScenePoint.player)
	add_child(ScenePoint.canvas_layer)
	ScenePoint.player.position = ScenePoint.player_pos
	#设置相机属性
	var camera2D = ScenePoint.player.get_node("Camera2D") as Camera2D
	camera2D.limit_bottom=112
	camera2D.limit_top=-112
	camera2D.limit_right=210
	camera2D.limit_left=-210

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
