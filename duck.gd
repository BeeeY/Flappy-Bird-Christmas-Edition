extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -500.0

func _ready() -> void:
	$AnimatedSprite2D.animation = "default"
	set_physics_process(false)

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		$AnimatedSprite2D.animation = "flap"
		await get_tree().create_timer(0.2).timeout
		$AnimatedSprite2D.animation = "default"

	move_and_slide()

func spawn(pos):
	position = pos
