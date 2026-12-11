extends Node2D
var weapon_pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#武器翻转
	EventManager.change_dir.connect(
		func(is_right):
			for weapon in get_children():
				weapon.flip_h = not is_right
	)
	#保存武器的默认位置
	weapon_pos = position
	#武器的上下移动
	EventManager.player_up_down.connect(
		func(is_up):
			position = weapon_pos if is_up else Vector2(weapon_pos.x,weapon_pos.y+1)
	)
	#切换武器
	EventManager.weapon.connect(
		func(weapon_index):
			if weapon_index == 1:
				$Weapon1.visible = true
				$Weapon2.visible = false
			if weapon_index ==2:
				$Weapon1.visible = false
				$Weapon2.visible = true
				
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass
