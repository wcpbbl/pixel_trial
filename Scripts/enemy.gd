extends CharacterBody2D
class_name Enemy
@export var die_sfx:AudioStream
#敌人两种状态
enum State{
	idle,
	run
}
#效果
@export var effect_scene:PackedScene
var state:State = State.idle
var timer:float
#移动方向
var dir:Vector2
#动画子节点
@onready var ani:AnimatedSprite2D = $AnimatedSprite2D
#血量
@export var hp = 100
#用来控制敌人被击打变色
var colorTimer =0
#怪物血条
@onready var hp_bar:ProgressBar=$HPBar
#攻击域
@onready var enemy_attack_area:Area2D=$EnemyAttackArea
#hpbar显示倒计时，被攻击后显示1s
var hp_bar_timer:float=0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer = randf_range(0.0,2.0)
	hp_bar.max_value=hp
	hp_bar.value=hp
	hp_bar.visible=false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if state==State.idle:
		ani.play("idle")
		if timer>1:
			timer=0
			state = State.run
			return
	if state==State.run:
		ani.play("run")
		if timer>5:
			timer=0
			state = State.idle
			return
		#找到玩家的方向 玩家-敌人向量 朝着玩家移动，并且归一化向量
		var player=get_tree().get_first_node_in_group("Player")
		if player:
			dir=(player.global_position-global_position).normalized()
			
		#速度随power变化(每升一级+10
		#朝上面的方向移动
		var move_speed:float=10.0+(Weapon2.power-1)*10.0
		velocity = dir*move_speed
		move_and_slide()
		#翻转
		if velocity.x>0:
			ani.flip_h=false
			enemy_attack_area.scale.x=1
		else:
			ani.flip_h=true
			enemy_attack_area.scale.x=-1
	timer +=delta
	#变色
	if colorTimer>0:
		colorTimer-=delta*5
		modulate=Color.from_hsv(0,colorTimer,1)
	#血条
	if hp_bar_timer>0:
		hp_bar_timer-=delta
		if hp_bar_timer<=0:
			hp_bar.visible=false
	
func get_hit(value:int,player_position:Vector2,is_weapon1:bool=false):
	hp-=value
	#更新血条并且设置1s显示时间
	hp_bar.value=hp
	hp_bar.visible=true
	hp_bar_timer=1.0
	#敌人受到伤害还会变色，主要修改animateSprite2D的modulate属性HSV从0→增加再减回去
	colorTimer=1
	#如果用的是近战武器，敌人被打会往反方向弹开3像素
	if is_weapon1:
		var knockback_dir = (global_position - player_position).normalized()
		move_and_collide(knockback_dir * 3)
	#如果血量低于0 销毁
	if hp<=0:
		#播放死亡粒子特效
		var effect:Node2D = effect_scene.instantiate() as Node2D
		#粒子的位置就是敌人的位置（先设定位置再add_child防止偏移
		effect.global_position = global_position
		get_tree().root.add_child(effect)
		
		#播放死亡音效
		AudioManager.play_sfx(die_sfx)
		#添加物品到背包
		InventoryManagement.add_item("Crystal",5)
		#触发提示信息
		var count=InventoryManagement.get_item_count("Crystal")
		Tip.instance.show_tip("Get Crystal x5!")
			
		queue_free()
