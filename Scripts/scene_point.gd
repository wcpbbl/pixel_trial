extends Area2D
class_name ScenePoint
@export var scene:PackedScene
#传送到新关卡的位置
@export var pos:Vector2
#玩家
static var player:Player
#UI
static var canvas_layer:CanvasLayer
#玩家位置
static var player_pos:Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _switch_scene():
		#从当前节点移除
	get_tree().current_scene.remove_child(player)
	get_tree().current_scene.remove_child(canvas_layer)
	#切换场景
	get_tree().change_scene_to_packed(scene)
	
func _on_area_entered(area: Area2D) -> void:
	#先判断是不是玩家(的身体区域）
	if area.name != "PlayerBodyArea2D":
		return
	#切换场景前保存数据
	player = area.get_parent() as Player
	player_pos = pos
	canvas_layer = get_tree().current_scene.get_node("CanvasLayer")
	#使用call_deferred
	_switch_scene.call_deferred()
		
