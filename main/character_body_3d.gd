extends CharacterBody3D

@export var speed: float = 5.0

# Reference to the child Sprite3D node
@onready var sprite: Sprite3D = $Sprite3D

var walk_timer: float = 0.0
var walk_frame: int = 0
var current_row: int = 0  # 0 = Down, 1 = Right/Left, 2 = Up

func _ready() -> void:
	# Registers this character into the "player" group automatically
	add_to_group("player")

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
	
	if direction != Vector3.ZERO:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		
		update_facing_direction(input_dir)
		advance_walk_animation(delta)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
		
		walk_frame = 0
		if sprite:
			sprite.frame = current_row * 6

	move_and_slide()

func update_facing_direction(input: Vector2) -> void:
	if not sprite:
		return
		
	if input.y > 0:       # Down
		current_row = 0
		sprite.flip_h = false
	elif input.y < 0:     # Up
		current_row = 2
		sprite.flip_h = false
	elif input.x > 0:     # Right
		current_row = 1
		sprite.flip_h = false
	elif input.x < 0:     # Left
		current_row = 1
		sprite.flip_h = true

func advance_walk_animation(delta: float) -> void:
	if not sprite:
		return
		
	walk_timer += delta * 10.0
	if walk_timer >= 1.0:
		walk_timer = 0.0
		walk_frame = (walk_frame + 1) % 6
	
	sprite.frame = (current_row * 6) + walk_frame
