extends Sprite2D

@onready var ani:AnimationPlayer = $AnimationPlayer
@export var hit_sfx:AudioStream
var is_right=true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#方向
	EventManager.change_dir.connect(
		func(isRight):
			is_right = isRight
	)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible == false:
		return 
	#攻击 如果动画未播完就不打断 并且判断方向
	if Input.is_action_just_pressed("attack") and not ani.is_playing():
		AudioManager.play_sfx(hit_sfx)
		ani.play("attack_r" if is_right else "attack_l")
	#攻击检测 设定动画时间在0.02-0.18之间是有效攻击时间 其他区间就不触发攻击检测
	if ani.current_animation == "attack_r" or ani.current_animation == "attack_l":
		#开始攻击检测
		if ani.current_animation_position>0.02 and ani.current_animation_position<0.18:
			EventManager.attack.emit(true)
		#结束攻击检测
		else:
			EventManager.attack.emit(false)
