extends CanvasLayer

var score = 0

signal start

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Score.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	$ColorRect.hide()
	$Label.hide()
	$Start.hide()
	$Score.text = "0"
	$Score.show()
	score = 0
	start.emit()


func _on_pipe_score() -> void:
	score += 1
	$Score.text = str(score)
