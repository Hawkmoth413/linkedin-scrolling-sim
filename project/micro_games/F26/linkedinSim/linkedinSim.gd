extends MicroGame

var cardScene = preload("res://micro_games/F26/linkedinSim/card.tscn")
var connections: int = -1
var goal_connections: int = 10

@onready var scroll_list = $PhoneUI/ScrollList

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gain_connection()
	for i in range(20):
		generate_row(2)

func on_lose():
	audio_service.paused = true
	

func win():
	#label.text = "You Won"
	pass

func gain_connection():
	connections+=1
	$Label.text = "Connections: " + str(connections) +"/"+str(goal_connections)
	if connections >= goal_connections:
		win()


func _unhandled_input(event) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if $PhoneUI.scroll_vertical%200 < 30:
				generate_row(2) 
		
func generate_row(card_count: int) -> void:
	var iconHolder = HBoxContainer.new()
	for i in range(0, card_count):
		var card = cardScene.instantiate()
		iconHolder.add_child(card) # this is a test 
		card.button_pressed.connect(gain_connection)
		card.name = "TEST"
		card.description = "PLACEHOLDER"
		
		
	scroll_list.add_child(iconHolder)
