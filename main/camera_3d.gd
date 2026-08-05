extends Camera3D

@export var follow_speed: float = 8.0

@onready var target: Node3D = get_parent() as Node3D
var offset: Vector3

func _ready() -> void:
	# Detaches visual movement from parent so we can lerp smoothly
	top_level = true
	if target:
		offset = global_position - target.global_position

func _physics_process(delta: float) -> void:
	if target:
		var target_pos := target.global_position + offset
		global_position = global_position.lerp(target_pos, follow_speed * delta)
