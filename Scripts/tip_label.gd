extends Label

var timer:float =1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer-=delta
	if timer<0:
		queue_free()
	#每秒向上飘30个像素
	position+=Vector2(0,-30*delta)
