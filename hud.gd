extends CanvasLayer

var score = 0

signal start

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Score.hide()
	$FinalScore.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	$ColorRect.hide()
	$FinalScore.hide()
	$Label.hide()
	$Start.hide()
	$Score.text = "0"
	$Score.show()
	score = 0
	start.emit()


func _on_pipe_score() -> void:
	score += 1
	$Score.text = str(score)

func game_over():
	$Score.hide()
	$ColorRect.show()
	$FinalScore.text = "Final Score: " + str(score)
	$FinalScore.show()
	$Label.text = "Game Over!"
	$Label.show()
	$Start.text = "Try Again?"
	$Start.show()
