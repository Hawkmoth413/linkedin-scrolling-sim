extends MicroGame

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func on_lose():
	audio_service.paused = true
	

func on_win():
	#label.text = "You Won"
	pass

func _unhandled_input(event) -> void:
	if event.is_action_pressed("space"):
		trigger_game_won()
		
func generate_double_panel() -> void:
	pass
