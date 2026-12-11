extends CharacterBody2D
class_name Player

@export var speed:float = 100.0
@onready var ani:AnimatedSprite2D = $AnimatedSprite2D
@export var hp:int = 100
@onready var body_area:Area2D = $PlayerBodyArea2D
@export var be_hit_sfx:AudioStream
var invincible_timer:float =0.0
var isRight = true
func _ready() -> void:
	EventManager.heal_player.connect(
		func(value:int):
			hp=value
			#更新血条ui信号
			EventManager.player_hp_changed.emit(hp)
			
	)
func _physics_process(delta: float) -> void:
	#获取按键朝向
	var dir = Input.get_vector("left", "right", "up", "down")
	#获取带速度的朝向并设置给速度属性
	velocity = dir*speed
	if velocity.x>0 :
		isRight=true
		EventManager.change_dir.emit(isRight)
	elif velocity.x<0:
		isRight=false
		EventManager.change_dir.emit(isRight)
	#放动画
	if velocity == Vector2.ZERO:
		ani.play("idle_r" if isRight else "idle_l")
	else:
		ani.play("run_r" if isRight else "run_l")

	move_and_slide()
	
	#受击后无敌时间处理
	if invincible_timer>0:
		invincible_timer-=delta
		ani.modulate.a=0.3 if int(invincible_timer*15)%2==0 else 1.0
		if invincible_timer<0:
			#无敌时间结束
			invincible_timer=0
			ani.modulate.a=1.0
			check_enemy_overlap()
#检测主角是否还和敌人有碰撞
func check_enemy_overlap():
	for area in body_area.get_overlapping_areas():
		if area.name=="EnemyAttackArea":
			#敵人攻擊力也隨武器等級提升
			be_hit(10+(Weapon2.power-1)*3)	
func frame_changed():
	if not ani:
		return 
	if ani.animation in ["run_l","run_r"]:
		if ani.frame==0 or ani.frame==3:
			EventManager.player_up_down.emit(false)
		else:
			EventManager.player_up_down.emit(true)
	else:
		EventManager.player_up_down.emit(true)

#主角受到伤害
func be_hit(value:int):
	if hp<=0 or invincible_timer>0:
		return
	hp-=value
	print("当前血量",hp)
	#设置一秒无敌时间
	invincible_timer=1.0
	AudioManager.play_sfx(be_hit_sfx)
	if hp<=0:
		hp=0
		#血量归零时触发游戏结束信号
		EventManager.game_over.emit()
	#更新最新血量值
	EventManager.player_hp_changed.emit(hp)

#
func _on_player_body_area_2d_area_entered(area: Area2D) -> void:
	if area.name=="EnemyAttackArea":
		be_hit(10+(Weapon2.power-1)*3)
