extends CharacterBody2D

@onready var anim_sprite := $AnimatedSprite2D
@onready var collider := $CollisionShape2D

@onready var health_comp := $HealthComponent

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_mouse_button"):
		health_comp.hurt(10)
	if Input.is_action_just_pressed("right_mouse_button"):
		health_comp.heal(10)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()
	_update_animations()

func _update_animations():
	if velocity.y != 0.0:
		anim_sprite.play("jump")
	elif abs(velocity.x) > 0.0:
		anim_sprite.play("walk")
	else:
		anim_sprite.play("default")
	
	if abs(velocity.x) > 0.0:
		anim_sprite.scale.x = sign(velocity.x) * abs(anim_sprite.scale.x)


func _on_died() -> void:
	queue_free()
