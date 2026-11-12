extends PanelContainer

@onready var connect_button: TextureButton = $Content/ConnectButton
@onready var icon_label: TextureRect = $Content/Icon
@onready var name_label: Label = $Content/Name
@onready var description_label: Label = $Content/Description

@export var username: String = ""
@export var description: String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect_button.mouse_filter = Control.MOUSE_FILTER_STOP
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_connect_button_pressed() -> void:
	connect_button.disabled = true
	pass # Replace with function body.
