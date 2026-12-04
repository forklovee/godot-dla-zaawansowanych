class_name DashState extends State

@export var duration := 0.15
@export var dash_speed := 700.0

var _time_left := 0.0
var _direction := 1.0

func enter() -> void:
	_time_left = duration
	_direction = signf(ch.anim_sprite.scale.x)

func physics_process(delta: float):
	ch.velocity = Vector2(_direction * dash_speed, 0.0)
	ch.move_and_slide()

	_time_left -= delta
	if _time_left <= 0.0:
		transitioned.emit(&"DefaultState")
