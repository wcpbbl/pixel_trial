extends Node2D
@onready var ani:AnimatedSprite2D=$AnimatedSprite2D
@export var open_sfx:AudioStream
var can_open: bool = false
#防止连点
var is_open:bool=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and can_open and not is_open:
		if InventoryManagement.get_item_count("Key") >= 1:
			open_chest()
		else:
			Dialogue.instance.show_text("The chest is locked! Get the key and open it!")

func open_chest() -> void:
	get_tree().paused=true
	is_open=true
	InventoryManagement.remove_item("Key", 1)
	if open_sfx:
		AudioManager.play_sfx(open_sfx)

	ani.play("open")
	Tip.instance.show_tip("Found the Golden Turkey!")

	await get_tree().create_timer(1.2).timeout
	get_tree().paused=false
	#等待1s后切换到游戏通关scene
	get_tree().change_scene_to_file("res://Scenes/game_win.tscn")


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		can_open=true


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		can_open=false
	
