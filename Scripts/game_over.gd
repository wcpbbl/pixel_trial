extends Control
@export var game_over_sfx:AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventManager.game_over.connect(
		#显示游戏结束的UI
		func():
			#暂停bgm
			AudioManager.set_bgm_pause(true)
			AudioManager.play_sfx(game_over_sfx)
			visible=true #显示gameover面板
			get_tree().paused=true #暂停整棵树
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	#要讲场景树恢复运行
	get_tree().paused=false
	#重放bgm
	AudioManager.restart_bgm()
	#清空背包
	InventoryManagement.clear_all()
	#重置武器等级
	Weapon2.power=1
	#切回游戏主场景
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
