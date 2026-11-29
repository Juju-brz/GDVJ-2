extends Popup

@export var popUp : Popup

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_filter_but_pressed() -> void:
	if self.visible == true:
		self.visible = false
	else:
		self.visible = true
