extends MicroGame

var cardScene = preload("res://micro_games/F26/linkedinSim/card.tscn")
var connections: int = 0
var goal_connections: int = 8
var num_panels = 10
const panel_height = 275

@onready var scroll_list = $PhoneUI/ScrollList

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = str(connections) +"/"+str(goal_connections)
	for i in range(10):
		generate_row(2)

func on_lose():
	audio_service.paused = true
	

func on_win():
	#code for winning
	pass

	

func gain_connection():
	connections+=1
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property($Label, "scale", Vector2(1.3, 1.3), 0.10)
	tween.set_ease(Tween.EASE_IN)
	tween.chain().tween_property($Label, "scale", Vector2(1.0,1.0), 0.10)
	$Label.pivot_offset = $Label.size * 0.5
	$Label.text = str(connections) +"/"+str(goal_connections)
	if connections >= goal_connections:
		trigger_game_won()


func _unhandled_input(event) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if $PhoneUI.scroll_vertical > (num_panels-10)*panel_height:
				generate_row(2) 
				num_panels+=1
		
func generate_row(card_count: int) -> void:
	var iconHolder = HBoxContainer.new()
	for i in range(0, card_count):
		var card = cardScene.instantiate()
		iconHolder.add_child(card) # this is a test 
		card.button_pressed.connect(gain_connection)
		card.name = "TEST"
		card.description = "PLACEHOLDER"
		
		
	scroll_list.add_child(iconHolder)
