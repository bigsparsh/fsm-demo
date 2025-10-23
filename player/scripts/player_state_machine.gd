class_name PlayerStateMachine
extends Node2D

@export var init_state : State = null
var state_stack := []
var state_map := {}

@onready var curr_state: State = (func get_initial_state() -> State:
	return init_state if init_state != null else get_child(0)
).call():
	set(new_val):
		curr_state = new_val
		queue_redraw()

var default_font : Font = ThemeDB.fallback_font;

func _ready() -> void:
	for state_node: State in get_children():
		state_node.finished.connect(_transition_to_next_state)

	await owner.ready
	curr_state.enter("")

func _transition_to_next_state (target_state_path: String, data: Dictionary = {}) -> void:
	# print("FROM " + curr_state.name + " -> " + target_state_path)
	assert(has_node(target_state_path), owner.name + ": Trying to transition to state " + target_state_path +  " but it doesn't exists.")

	var previous_state_path := curr_state.name
	curr_state.exit()
	curr_state = get_node(target_state_path)
	curr_state.enter(previous_state_path, data)

func _unhandled_input(event: InputEvent) -> void:
	curr_state.handle_input(event)

func _process(delta: float) -> void:
	curr_state.update(delta)

func _physics_process(delta: float) -> void:
	curr_state.physics_update(delta)

func _draw() -> void:
	draw_string(default_font, Vector2(0, -50),curr_state.name, HORIZONTAL_ALIGNMENT_CENTER, 150, 22)
