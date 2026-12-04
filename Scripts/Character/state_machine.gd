class_name StateMachine extends Node

@export var starting_state: State

var current: State
var states: Dictionary = {}

func _ready() -> void:
	await get_parent().ready
	for child in get_children():
		if child is State:
			child.ch = get_parent()
			child.transitioned.connect(_on_transitioned)
			states[child.name] = child
	current = starting_state
	if current:
		current.enter()

func _physics_process(delta: float) -> void:
	if current:
		current.physics_process(delta)

func _on_transitioned(state_name: StringName) -> void:
	current.exit()
	current = states[state_name]
	current.enter()
