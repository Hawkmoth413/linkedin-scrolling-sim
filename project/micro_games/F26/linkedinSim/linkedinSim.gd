extends MicroGame

var cardScene = preload("res://micro_games/F26/linkedinSim/card.tscn")
var connections: int = 0
var goal_connections: int = 10
var num_panels = 10
const panel_height = 200

@export var section_headers : SectionHeader
@export var names : StringList
@export var descriptions : StringList
@export var icons : StringList
@export var banners : StringList

var text_theme = preload("uid://b71o4gdqvi4cv")
var last_header : String = ""
var last_name : String  = ""
var last_desc : String  = ""
var last_icon : String = ""
var last_banner : String = ""

var first = true

@onready var scroll_list = $Phone/PhoneUI/ScrollList

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_header()
	$Label.text = str(connections) +"/"+str(goal_connections)
	for i in range(10):
		generate_row(2)
	

func on_lose():
	pass
	

func on_win():
	#code for winning
	pass

	

func gain_connection():
	$AudioStreamPlayer.play(0.2)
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
			if $Phone/PhoneUI.scroll_vertical > (num_panels-10)*panel_height:
				generate_row(2) 
				num_panels+=1


func add_header():
	var line_break = ColorRect.new()
	line_break.color = Color(0.999, 0.973, 0.936, 1.0)
	line_break.custom_minimum_size = Vector2(0,20)
	scroll_list.add_child(line_break)
	
	var header_holder = HBoxContainer.new()
	header_holder.set("theme_override_constants/separation", 6)
	var breaker = Control.new()
	breaker.custom_minimum_size = Vector2(10,0)
	header_holder.add_child(breaker)
	
	
	var new_header = Label.new()
	var new_header_text = section_headers.headers.pick_random()
	while new_header_text == last_header:
		new_header_text = section_headers.headers.pick_random()
	last_header = new_header_text
	new_header.text  = new_header_text
	new_header.theme = text_theme
	new_header.set("theme_override_font_sizes/font_size", 16)
	new_header.set("theme_override_colors/font_color", Color.BLACK)
	new_header.custom_minimum_size = Vector2(240,0)
	
	new_header.autowrap_mode = TextServer.AUTOWRAP_WORD
	header_holder.add_child(new_header)
	scroll_list.add_child(header_holder)

func generate_row(card_count: int) -> void:
	var iconHolder = HBoxContainer.new()
	iconHolder.add_child(Control.new())
	for i in range(0, card_count):
		var card = cardScene.instantiate()
		
		card.button_pressed.connect(gain_connection)
		var this_name = names.strings.pick_random()
		while this_name == last_name:
			this_name = names.strings.pick_random()
		last_name = this_name
		card.username = this_name
		
		var desc = descriptions.strings.pick_random()
		while desc == last_desc:
			desc = descriptions.strings.pick_random()
		last_desc = desc
		card.description = desc
		
		var icon = icons.strings.pick_random()
		while icon == last_icon:
			icon = icons.strings.pick_random()
		last_icon = icon
		card.icon_image_path = icon
		
		var banner = banners.strings.pick_random()
		while banner == last_banner:
			banner = banners.strings.pick_random()
		last_banner = banner
		card.banner_image_path = banner
		iconHolder.add_child(card) # this is a test 
	iconHolder.add_child(Control.new())
	iconHolder.alignment = BoxContainer.ALIGNMENT_CENTER
	iconHolder.set("theme_override_constants/separation", 9)
	
	if randi_range(1,10) == 1 and not first:
		add_header()
	first = false
	scroll_list.add_child(iconHolder)
