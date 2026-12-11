extends ProgressBar
@onready var hp_text:Label=$HPText

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#初始化
	hp_text.text = "%d / %d" % [value, max_value]
	#监听血量更改信号
	EventManager.player_hp_changed.connect(
		func(new_hp:int):
			value=new_hp
			hp_text.text = "%d / %d" % [new_hp,max_value]
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
