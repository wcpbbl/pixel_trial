class_name Weapon2
extends Sprite2D
@export var bullet_scenes:PackedScene
@export var shoot_sfx:AudioStream

#发射子弹的时间间隔
var timer:float = 0
#发射位置
var fire_point:Vector2 = Vector2(11,-1)
#当前子弹威力(static设成全局变量
static var power:int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#防止切关ready重复执行
	if not EventManager.change_dir.is_connected(_on_change_dir):
		EventManager.change_dir.connect(_on_change_dir)
	if not EventManager.power_up.is_connected(_on_power_up):
		EventManager.power_up.connect(_on_power_up)
func _on_power_up():
	power=power+1 if power<5 else 5
func _on_change_dir(is_right:bool):
	fire_point=Vector2(11 if is_right else -11, -1)
#创建子弹
func create_bullet(dir:Vector2):
	#反转子弹
	if fire_point.x<0:
		dir *= Vector2(-1,1)
	#创建子弹
	var bullet = bullet_scenes.instantiate() as Bullet
	get_tree().root.add_child(bullet)
	bullet.global_position = global_position + fire_point
	bullet.dir = dir

#攻击
func attack():
	AudioManager.play_sfx(shoot_sfx)
	if power==1:
		create_bullet(Vector2.RIGHT)
	elif power==2:
		create_bullet(Vector2.RIGHT)
		create_bullet(Vector2(1,0.2))
		create_bullet(Vector2(1,-0.2))
	elif power==3:
		create_bullet(Vector2.RIGHT)
		create_bullet(Vector2(1,0.2))
		create_bullet(Vector2(1,-0.2))
		create_bullet(Vector2(1,0.4))
		create_bullet(Vector2(1,-0.4))
	elif power==4:
		create_bullet(Vector2.RIGHT)
		create_bullet(Vector2(1,0.2))
		create_bullet(Vector2(1,-0.2))
		create_bullet(Vector2(1,0.4))
		create_bullet(Vector2(1,-0.4))
		create_bullet(Vector2(0,1))
		create_bullet(Vector2(0,-1))
	elif power==5:
		create_bullet(Vector2.RIGHT)
		create_bullet(Vector2(1,0.2))
		create_bullet(Vector2(1,-0.2))
		create_bullet(Vector2(1,0.4))
		create_bullet(Vector2(1,-0.4))
		create_bullet(Vector2(0,1))
		create_bullet(Vector2(0,-1))
		create_bullet(Vector2(-1,0))
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible == false:
		return
	timer += delta
	if timer>0.1 and Input.is_action_pressed("attack"):
		timer = 0
		attack()
