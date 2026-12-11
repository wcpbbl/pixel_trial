extends Node2D
#粒子子节点
@onready var particle:CPUParticles2D = $CPUParticles2D
var timer:float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#播放一次粒子效果
	particle.emitting = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer +=delta
	if timer>1:
		queue_free()
