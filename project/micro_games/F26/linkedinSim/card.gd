extends PanelContainer

signal button_pressed

@onready var connect_button: TextureButton = $VSplitContainer/VBoxContainer/ConnectButton
@onready var banner_label: TextureRect = $Banner
@onready var icon_label: TextureRect = $VSplitContainer/Content/PanelContainer/Icon
@onready var name_label: Label = $VSplitContainer/Content/Name
@onready var description_label: Label = $VSplitContainer/Content/Description

@export var username: String = ""
@export var description: String = ""
@export var icon_image_path: String = ""
@export var banner_image_path: String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name_label.text = username
	description_label.text = description
	connect_button.mouse_filter = Control.MOUSE_FILTER_STOP
	icon_label.texture = load(icon_image_path)
	banner_label.texture = load(banner_image_path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_connect_button_pressed() -> void:
	connect_button.disabled = true
	button_pressed.emit()
