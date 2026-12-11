extends Node
@onready var bgm_player:AudioStreamPlayer=$BGMPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#接收短的音效并播放
func play_sfx(stream:AudioStream)->void:
	if not stream:
		return
	#创建一个播放器节点
	var player = AudioStreamPlayer.new()
	player.stream = stream
	#随机音高
	player.pitch_scale =randf_range(0.95,1.05)
	#让短音效播放器在游戏暂停（paused = true）时依然能继续播放完
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	#把播放器节点挂到场景树下
	add_child(player)
	#finish信号连接销毁player
	player.finished.connect(player.queue_free)
	player.play()
func set_bgm_pause(is_pause:bool):
	bgm_player.stream_paused=is_pause
	
func restart_bgm() -> void:
	bgm_player.stream_paused = false
	bgm_player.play(0.0)
