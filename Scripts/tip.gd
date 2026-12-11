extends Control
class_name Tip
@export var tip_label_scene:PackedScene
@export var tip_sfx: AudioStream
#单例模式
static var instance:Tip 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instance = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#显示提示标签
func show_tip(text:String):
	var label = tip_label_scene.instantiate() as Label
	label.text = text
	add_child(label)
	AudioManager.play_sfx(tip_sfx)
