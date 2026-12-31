extends VBoxContainer

const Checkbutton = preload("res://UI/checkButton.tscn")
var checkid = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_comp_videos_pressed() -> void:
	pass # Replace with function body.
	var new_instance = Checkbutton.instantiate()
	new_instance.id = checkid
	checkid += 1
	add_child(new_instance)
