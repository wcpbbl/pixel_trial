extends Node2D

@export var enemy_scene:PackedScene
var timer:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer+=delta
	var spwan_fre:float = 1-(Weapon2.power)*0.1
	if timer>spwan_fre:
		timer=0
		#最大敌人数也随着等级增加而提升（8→每级加8
		var max_enemies:int =Weapon2.power*8
		#检查有几个敌人，如果小于5就增加新敌人
		if get_child_count()<max_enemies:
			var enemy:Enemy = enemy_scene.instantiate() as Enemy
			add_child(enemy)
			#随机位置
			var pos:Vector2 = global_position
			pos.x=randi_range(-100,100)
			pos.y=randi_range(-100,100)
			enemy.global_position = pos
