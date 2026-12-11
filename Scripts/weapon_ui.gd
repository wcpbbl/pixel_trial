extends Control



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_weapon1_select(toogle: bool):
	if toogle:
		EventManager.weapon.emit(1)
		
func _on_weapon2_select(toogle: bool):
	if toogle:
		EventManager.weapon.emit(2)
		
