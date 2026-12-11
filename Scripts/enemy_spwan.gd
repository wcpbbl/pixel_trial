extends Node2D

@export var enemy_scene:PackedScene
var timer:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer+=delta
	if timer>3:
		timer=0
		#检查有几个敌人，如果小于5就增加新敌人
		if get_child_count()<5:
			var enemy:Enemy = enemy_scene.instantiate() as Enemy
			add_child(enemy)
			#随机位置
			var pos:Vector2 = global_position
			pos.x=randi_range(-100,100)
			pos.y=randi_range(-100,100)
			enemy.global_position = pos
