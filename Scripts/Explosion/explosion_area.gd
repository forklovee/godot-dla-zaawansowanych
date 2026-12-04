class_name ExplosionArea extends Area2D

@onready var collider := $CollisionShape2D
@onready var anim_sprite := $Sprite2D
@onready var sfx := $Explosion

var damage: int = 10

func _ready() -> void:
	monitoring = false
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	for ch in body.get_children():
		if ch is ExplosionComponent:
			ch.explode()
		if ch is HealthComponent:
			ch.hurt(damage)

func explode(new_radius: float, new_damage: int):
	if !is_node_ready():
		await ready

	monitoring = true
	var new_scale: float = new_radius / collider.shape.radius
	scale = Vector2.ONE * new_scale
	damage = new_damage
	anim_sprite.play_backwards("Explode")
	sfx.play()
	sfx.finished.connect(_on_finished, CONNECT_ONE_SHOT)

func _on_finished():
	queue_free()
