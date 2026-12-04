class_name DefaultState extends State

func physics_process(delta: float):
	if not ch.is_on_floor():
		ch.velocity += ch.get_gravity() * delta

	if Input.is_action_just_pressed("jump") and ch.is_on_floor():
		ch.velocity.y = ch.jump_velocity

	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		ch.velocity.x = direction * ch.speed
	else:
		ch.velocity.x = move_toward(ch.velocity.x, 0, ch.speed)
	ch.move_and_slide()

	_update_animations()

	if Input.is_action_just_pressed("dash"):
		transitioned.emit(&"DashState")

func _update_animations() -> void:
	var sprite := ch.anim_sprite
	if not ch.is_on_floor():
		sprite.play("jump")
	elif absf(ch.velocity.x) > 0.0:
		sprite.play("walk")
	else:
		sprite.play("default")

	if absf(ch.velocity.x) > 0.0:
		sprite.scale.x = signf(ch.velocity.x) * absf(sprite.scale.x)
