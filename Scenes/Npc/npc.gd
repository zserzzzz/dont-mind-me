extends CharacterBody2D


@onready var navagent: NavigationAgent2D = $NavigationAgent2D
@export var target: Marker2D

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		navagent.target_position = get_global_mouse_position()

func _ready() -> void:
	navagent.target_position = target.global_position

func _physics_process(delta: float) -> void:
	var n_pos := navagent.get_next_path_position()
	#velocity += n_pos
	move_and_slide()

func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity += safe_velocity
