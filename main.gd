extends Node2D

signal game_over

const pipe_scene = preload("res://pipe.tscn")

var pipe_list = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PipeTimer.stop()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("q"):
		$Quack.play()

func _on_hud_start() -> void:
	$Duck.spawn($Spawn.position)
	$Duck.set_physics_process(true)
	$PipeTimer.start()

func _on_pipe_timer_timeout() -> void:
	var pipe = pipe_scene.instantiate()
	pipe.add_to_group("pipes")
	pipe.position = Vector2(500, randf_range(250, 550))
	pipe.game_over.connect(_on_pipe_game_over)
	pipe.score.connect($hud._on_pipe_score)
	add_child(pipe)


func _on_area_2d_2_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("player"):
		game_over.emit()


func _on_pipe_game_over() -> void:
	get_tree().call_group("pipes", "queue_free")
	$PipeTimer.stop()
	game_over.emit()
