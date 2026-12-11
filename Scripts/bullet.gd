extends Node2D
class_name Bullet
#方向
var dir = Vector2.RIGHT
#存活时间
var timer:float = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#移动
	position += dir *200*delta
	#存活时间到了后销毁
	timer-=delta
	if timer<0:
		queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	#判断进入的area是否为敌人
	if area.get_parent().is_in_group("Enemy"):
		var enemy = area.get_parent()
		#调用敌人受到伤害的方法
		#子弹伤害每升一级加3
		enemy.get_hit(10+(Weapon2.power-1)*3,global_position)
		#销毁子弹
		queue_free()
