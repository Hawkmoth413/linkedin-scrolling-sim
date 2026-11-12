extends MicroGame

var cardScene = preload("res://micro_games/F26/linkedinSim/card.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_row(2)

func on_lose():
	audio_service.paused = true
	

func on_win():
	#label.text = "You Won"
	pass

func _unhandled_input(event) -> void:
	if event.is_action_pressed("space"):
		trigger_game_won()
		
func generate_row(card_count: int) -> void:
	var iconHolder = HBoxContainer.new()
	for i in range(0, card_count):
		var card = cardScene.instantiate()
		iconHolder.add_child(card) # this is a test 
		card.name = "TEST"
		card.description = "PLACEHOLDER"
	add_child(iconHolder)
	pass
