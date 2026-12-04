class_name Character extends CharacterBody2D

@export var speed := 300.0
@export var jump_velocity := -400.0

@onready var anim_sprite := $AnimatedSprite2D
@onready var health_comp := $HealthComponent

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("killself_button"):
		health_comp.hurt(health_comp.max_health)

func _on_died() -> void:
	queue_free()
