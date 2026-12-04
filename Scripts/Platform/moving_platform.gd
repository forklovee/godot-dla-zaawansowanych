@tool
extends AnimatableBody2D

@export var distance := Vector2(200, 0):
	set(value):
		distance = value
		queue_redraw()
@export var speed := 1.0

var _start: Vector2
var _t := 0.0

func _ready() -> void:
	_start = position

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	_t += delta * speed
	position = _start + distance * (sin(_t) + 1.0) * 0.5

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_line(Vector2.ZERO, distance, Color.YELLOW, 2.0)
		draw_circle(distance, 6.0, Color.YELLOW)
