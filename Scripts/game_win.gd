extends Control
@export var start_sfx:AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	AudioManager.play_sfx(start_sfx)
	InventoryManagement.clear_all()
	Weapon2.power=1
	AudioManager.restart_bgm()
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
