extends Node
#改变角色朝向的信号，右true左false
signal change_dir(is_right: bool)
#角色低下还是抬起 高true低false
signal player_up_down(is_up: bool)
#切换武器0 1
signal weapon(weapon_index:int)
#武器1攻击检测
signal attack(is_attack:bool)
#子弹升级
signal power_up()
#游戏暂停
signal game_over()
#改变血量
signal player_hp_changed(new_hp:int)
#开关npc菜单
signal npc_menu(is_open:bool)
#玩家回血
signal heal_player(value:int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
