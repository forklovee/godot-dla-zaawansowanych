class_name HealthBarUI extends Control

@onready var health_bar := %ProgressBar

func setup(health_comp: HealthComponent):
	if !is_node_ready():
		await ready
	show()
	health_bar.value = health_comp.health
	health_bar.max_value = health_comp.max_health
	health_comp.got_hurt.connect(_on_hurt)
	health_comp.got_healt.connect(_on_healt)

func _on_hurt(health: int):
	health_bar.value = health
	if health < health_bar.max_value:
		show()

func _on_healt(health: int):
	health_bar.value = health
	if health == health_bar.max_value:
		hide()
