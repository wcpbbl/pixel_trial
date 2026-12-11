extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#是否开启攻击检测
	EventManager.attack.connect(
		func(is_attack):
			if is_attack:
				monitoring = true
			else:
				monitoring=false
	)
	#监听玩家方向
	EventManager.change_dir.connect(
		func(is_right):
			if is_right:
				scale = Vector2(1,1)
			else:
				scale = Vector2(-1,1)
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	 #判断进入区域的是否为敌人.（这里用的是设置分组的方法
	if area.get_parent().is_in_group("Enemy"):
		var enemy = area.get_parent()
		enemy.get_hit(20,global_position,true)
