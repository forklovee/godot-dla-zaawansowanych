class_name HealthComponent extends BaseComponent

signal got_hurt(health: int)
signal got_healt(health: int)
signal died

@onready var _health_bar_res := preload("res://Assets/UI/HealthBar.tscn")

@export_range(1, 200) var max_health := 100
@export_range(1, 200) var health := 100

func _ready() -> void:
	super()
	var health_bar: HealthBarUI = _health_bar_res.instantiate()
	owner.call_deferred("add_child", health_bar)
	health_bar.setup(self)

func hurt(damage: int):
	health = clamp(health-damage, 0, max_health)
	got_hurt.emit(health)
	if health == 0:
		died.emit()

func heal(value: int):
	health = clamp(health+value, 0, max_health)
	got_healt.emit(health)
