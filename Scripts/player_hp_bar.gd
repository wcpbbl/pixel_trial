extends ProgressBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#监听血量更改信号
	EventManager.player_hp_changed.connect(
		func(new_hp:int):
			value=new_hp
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
