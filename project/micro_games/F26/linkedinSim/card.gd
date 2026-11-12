extends PanelContainer

@onready var connect_button: Button = $Content/ConnectButton
@onready var icon: Label = $Content/Icon
@onready var username: Label = $Content/Name
@onready var description: Label = $Content/Description
@export var nameIcon: String = ""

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
