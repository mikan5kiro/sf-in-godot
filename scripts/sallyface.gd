extends CharacterBody2D
@export var animator : AnimatedSprite2D
@export var move_speed : float

var last_direction: String = "down"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var input_dir = Input.get_vector("left", "right", "up", "down")
	velocity = input_dir * move_speed
	
	update_animation(input_dir)
	
	move_and_slide()

func update_animation(input_dir: Vector2) -> void:
	if input_dir == Vector2.ZERO:
		# 静止 - 播放最后方向的静止动画
		animator.play(last_direction)
		return
	
	# 走动 - 根据输入方向播放走动动画
	var current_dir: String
	
	if abs(input_dir.x) > abs(input_dir.y):
		# 水平方向优先
		if input_dir.x > 0:
			current_dir = "right"
		else:
			current_dir = "left"
	else:
		# 垂直方向优先
		if input_dir.y < 0:
			current_dir = "up"
		else:
			current_dir = "down"
	
	# 播放走动动画
	animator.play(current_dir + "walk")
	
	# 记录当前方向供静止时使用
	last_direction = current_dir
